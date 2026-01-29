import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
import '../model_class/chat_models.dart';
import '../api_Services/api_Services.dart';
import 'chat_list_controller.dart';

class InboxController extends GetxController {
  //==================== STATE ====================
  final messages = <ChatMessageModel>[].obs;
  final isLoading = false.obs;
  final isLoadMore = false.obs;
  final isConnected = false.obs;
  final isOtherUserTyping = false.obs;

  final userName = 'User'.obs;
  final userProfile = ''.obs;
  final conversationId = 0.obs;
  final receiverId = 0.obs;
  final currentUserId = 0.obs;

  //==================== PAGINATION ====================
  int currentPage = 1;
  final hasMoreData = true.obs;

  //==================== SOCKET ====================
  WebSocketChannel? channel;
  Timer? _reconnectTimer;
  bool _isDisposed = false;

  @override
  void onInit() {
    super.onInit();
    _startController();
  }

  //==================== INIT FLOW ====================
  Future<void> _startController() async {
    try {
      isLoading.value = true;
      await _loadUserId();

      if (Get.arguments != null) {
        final args = Get.arguments;
        conversationId.value = args['id'] ?? 0;
        userName.value = args['name'] ?? 'User';
        userProfile.value = args['profile'] ?? '';
        receiverId.value = args['receiverId'] ?? 0;

        if (conversationId.value > 0) {
          await initChat(conversationId.value);
        } else if (receiverId.value > 0) {
          await _createConversationIfNeeded();
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Load current user id (ProfileController -> SharedPreferences)
  Future<void> _loadUserId() async {
    if (Get.isRegistered<ProfileController>()) {
      currentUserId.value = Get.find<ProfileController>().userId.value;
    }
    if (currentUserId.value == 0) {
      final prefs = await SharedPreferences.getInstance();
      currentUserId.value = prefs.getInt('user_id') ?? 0;
    }
    debugPrint('User ID: ${currentUserId.value}');
  }

  //==================== CHAT SETUP ====================
  Future<void> initChat(int convId) async {
    await loadChatHistory(convId);
    await connectToChatSocket(convId);
    markAsRead(convId);
  }

  //==================== HISTORY ====================
  Future<void> loadChatHistory(
    int convId, {
    bool isLoadMoreAction = false,
  }) async {
    if (!isLoadMoreAction) {
      currentPage = 1;
      hasMoreData.value = true;
    }
    if (!hasMoreData.value || (isLoadMoreAction && isLoadMore.value)) return;

    try {
      if (isLoadMoreAction) isLoadMore.value = true;

      final response = await ApiServices.getChatMessages(
        convId,
        page: currentPage,
      );
      if (response != null && response['results'] != null) {
        final history = (response['results'] as List)
            .map((e) => ChatMessageModel.fromJson(e))
            .toList();

        if (isLoadMoreAction) {
          messages.addAll(history);
        } else {
          messages.assignAll(history);
        }

        if (response['next'] == null) {
          hasMoreData.value = false;
        } else {
          currentPage++;
        }

        // Keep newest message at index 0
        messages.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        messages.refresh();
      }
    } catch (e) {
      debugPrint('History error: $e');
    } finally {
      isLoadMore.value = false;
    }
  }

  //==================== SOCKET ====================
  Future<void> connectToChatSocket(int convId) async {
    if (_isDisposed) return;

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) return;

    final uri = Uri.parse(
      '${ApiServices.socketBaseUrl}/ws/chat/$convId/?token=$token'.replaceFirst(
        'http',
        'ws',
      ),
    );

    try {
      channel = WebSocketChannel.connect(uri);
      isConnected.value = true;

      channel!.stream.listen(
        (event) => _handleSocketEvent(event, convId),
        onDone: () => _scheduleReconnect(convId),
        onError: (_) => _scheduleReconnect(convId),
      );
    } catch (_) {
      _scheduleReconnect(convId);
    }
  }

  // Reconnect socket after delay
  void _scheduleReconnect(int convId) {
    isConnected.value = false;
    if (_isDisposed) return;
    _reconnectTimer = Timer(const Duration(seconds: 3), () {
      connectToChatSocket(convId);
    });
  }

  // Handle socket events
  void _handleSocketEvent(dynamic event, int convId) {
    try {
      final data = json.decode(event);
      if (data['type'] == 'chat_message') {
        final msg = ChatMessageModel.fromJson(data['message']);
        _handleIncomingMessage(msg, convId);
      } else if (data['type'] == 'typing') {
        isOtherUserTyping.value = data['is_typing'] ?? false;
      }
    } catch (e) {
      debugPrint('Socket parse error: $e');
    }
  }

  // Insert real message and remove temp duplicate
  void _handleIncomingMessage(ChatMessageModel newMessage, int convId) {
    if (newMessage.conversation != convId && newMessage.conversation != 0)
      return;

    //final myIdStr = currentUserId.value.toString();

    final String myIdStr = currentUserId.value.toString();
    final String senderIdStr = newMessage.sender.toString();


    messages.removeWhere(
          (m) =>
      m.id == newMessage.id ||
          (m.sender.toString() == myIdStr &&
              m.content == newMessage.content &&
              m.id > 1000000000000), // টেম্পোরারি আইডি সাধারণত অনেক বড় হয়
    );

    messages.insert(0, newMessage);
    messages.refresh();


    if (Get.isRegistered<ChatListController>()) {
      Get.find<ChatListController>().updateConversationFromSocket(
        newMessage,
        convId,
      );
    }

    // messages.removeWhere(
    //   (m) =>
    //       m.id == newMessage.id ||
    //       (m.sender.toString() == myIdStr &&
    //           m.content == newMessage.content &&
    //           m.id > 1000000000000),
    // );

    // messages.insert(0, newMessage);
    // messages.refresh();

    // if (Get.isRegistered<ChatListController>()) {
    //   Get.find<ChatListController>().updateConversationFromSocket(
    //     newMessage,
    //     convId,
    //   );
    // }
  }

  // //==================== SEND ====================
  // Future<void> sendMessage(String text) async {
  //   if (text.trim().isEmpty) return;
  //   final content = text.trim();

  //   if (currentUserId.value == 0) {
  //     await _loadUserId();
  //   }
  //   final myId = currentUserId.value;

  //   final tempId = DateTime.now().millisecondsSinceEpoch;

  //   final tempMsg = ChatMessageModel(
  //     id: tempId,
  //     conversation: conversationId.value,
  //     sender: myId,
  //     content: content,
  //     messageType: 'text',
  //     isRead: false,
  //     createdAt: DateTime.now(),
  //     senderDetails: SenderDetails(
  //       id: myId,
  //       fullName: 'Me',
  //       profilePicture: '',
  //       userType: '',
  //       status: 'active',
  //     ),
  //   );

  //   messages.insert(0, tempMsg);
  //   messages.refresh();

  //   if (isConnected.value && channel != null) {
  //     try {
  //       channel!.sink.add(
  //         json.encode({'type': 'chat_message', 'message': content}),
  //       );
  //     } catch (_) {
  //       await _sendViaHttp(conversationId.value, content, tempId);
  //     }
  //   } else {
  //     await _sendViaHttp(conversationId.value, content, tempId);
  //   }
  // }



  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    final String messageContent = text.trim();

    final myId = currentUserId.value;
    // একটি খুব বড় টেম্পোরারি আইডি তৈরি করুন (যেমন বর্তমান সময়)
    final tempId = DateTime.now().millisecondsSinceEpoch;

    final tempMsg = ChatMessageModel(
      id: tempId, // এই বড় আইডিটি দেখে আমরা লোডার চিনব
      conversation: conversationId.value,
      sender: myId,
      content: messageContent,
      messageType: 'text',
      isRead: false,
      createdAt: DateTime.now(),
      senderDetails: SenderDetails(
        id: myId,
        fullName: 'Me',
        profilePicture: '',
        userType: '',
        status: 'active',
      ),
    );

    messages.insert(0, tempMsg);
    messages.refresh();

    // সকেট বা এপিআই এর মাধ্যমে মেসেজ পাঠান
    if (isConnected.value && channel != null) {
      channel!.sink.add(json.encode({'type': 'chat_message', 'message': messageContent}));
    } else {
      await _sendViaHttp(conversationId.value, messageContent, tempId);
    }
  }
  // Fallback HTTP send
  Future<void> _sendViaHttp(int convId, String content, int tempId) async {
    final success = await ApiServices.sendChatMessage(convId, content);
    if (success) {
      Future.delayed(const Duration(seconds: 1), () {
        loadChatHistory(convId);
      });
    } else {
      messages.removeWhere((m) => m.id == tempId);
      Get.snackbar('Error', 'Message failed to send');
    }
  }

  //==================== CONVERSATION ====================
  Future<void> _createConversationIfNeeded() async {
    final response = await ApiServices.startChatConversation(receiverId.value);
    if (response != null && response['id'] != null) {
      conversationId.value = response['id'];
      await initChat(conversationId.value);
    }
  }

  void markAsRead(int convId) => ApiServices.postMarkAsRead(convId);

  void sendTypingStatus(bool isTyping) {
    if (isConnected.value && channel != null) {
      channel!.sink.add(json.encode({'type': 'typing', 'is_typing': isTyping}));
    }
  }

  @override
  void onClose() {
    _isDisposed = true;
    _reconnectTimer?.cancel();
    channel?.sink.close();
    super.onClose();
  }
}
