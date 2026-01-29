import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
import '../model_class/chat_models.dart';
import '../api_Services/api_Services.dart';

class ChatListController extends GetxController {
  //==================== STATE ====================
  final conversations = <ChatConversationModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Ensure ProfileController is available
    if (!Get.isRegistered<ProfileController>()) {
      Get.put(ProfileController());
    }

    fetchConversations();
  }

  //==================== FETCH CONVERSATIONS ====================
  // Load full chat list from server (HTTP GET)
  Future<void> fetchConversations() async {
    try {
      isLoading.value = true;

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        debugPrint('Token not found');
        return;
      }

      final response = await http.get(
        Uri.parse(ApiServices.conversationsBase),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final List listData = decoded['results'] ?? [];

        final myId = Get.find<ProfileController>().userId.value;

        final parsedList = listData
            .map((e) => ChatConversationModel.fromJson(
          e,
          currentUserId: myId,
        ))
            .toList();

        _sortConversations(parsedList);
        conversations.assignAll(parsedList);

        debugPrint('Total conversations loaded: ${conversations.length}');
      } else {
        debugPrint('Server error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Fetch conversations error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  //==================== SOCKET UPDATE ====================
  // Update inbox when a new message arrives from socket
  void updateConversationFromSocket(ChatMessageModel newMessage, int convId) {
    try {
      final myId = Get.find<ProfileController>().userId.value;

      final index = conversations.indexWhere((c) => c.id == convId);

      if (index != -1) {
        final oldConv = conversations[index];

        final updatedConv = ChatConversationModel(
          id: oldConv.id,
          otherUser: oldConv.otherUser,
          lastMessage: newMessage.content,
          unreadCount:
          (newMessage.sender.toString() != myId.toString())
              ? oldConv.unreadCount + 1
              : oldConv.unreadCount,
          updatedAt: newMessage.createdAt,
        );

        // Move updated conversation to top
        conversations.removeAt(index);
        conversations.insert(0, updatedConv);

        _sortConversations(conversations);
        conversations.refresh();

        debugPrint('Conversation $convId moved to top');
      } else {
        // If conversation not found, reload list
        fetchConversations();
      }
    } catch (e) {
      debugPrint('Socket update error: $e');
    }
  }

  //==================== HELPERS ====================
  // Sort conversations by last update time
  void _sortConversations(List<ChatConversationModel> list) {
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  // Format message time for UI
  String formatTime(DateTime? date) {
    if (date == null) return '';

    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays > 7) return '${date.day}/${date.month}/${date.year}';
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
    return 'Just now';
  }

  // Pull-to-refresh handler
  Future<void> onRefresh() async => fetchConversations();
}
