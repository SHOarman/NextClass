import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../Services/Controller_view/inbox_controller.dart';
import '../../../../Services/model_class/chat_models.dart';
import '../../../profile_Screen/profileController/profile_controller.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final InboxController controller = Get.put(InboxController());
  final ProfileController profileController = Get.put(ProfileController());
  final TextEditingController msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        if (controller.hasMoreData.value && !controller.isLoadMore.value) {
          controller.loadChatHistory(
            controller.conversationId.value,
            isLoadMoreAction: true,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && controller.messages.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.messages.isEmpty) {
                return const Center(
                  child: Text(
                    "No messages yet. Say hi!",
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }

              final int myId = controller.currentUserId.value;

              return ListView.builder(
                controller: _scrollController,
                reverse: true,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final msg = controller.messages[index];
                  final bool isMe = (msg.sender == myId);

                  return Container(
                    key: ValueKey(msg.id),
                    child: _buildMessageBubble(msg, isMe),
                  );
                },
              );
            }),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      leadingWidth: 40,
      leading: IconButton(
        onPressed: () {
          Get.back();
        },
        icon: const Icon(Icons.arrow_back_ios),
        color: const Color(0xFF2563EB),
      ),
      title: Row(
        children: [
          Obx(
            () => CircleAvatar(
              radius: 18,
              backgroundImage: controller.userProfile.value.isNotEmpty
                  ? NetworkImage(controller.userProfile.value)
                  : null,
              child: controller.userProfile.value.isEmpty
                  ? const Icon(Icons.person)
                  : null,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    controller.userName.value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                Obx(
                  () => Text(
                    controller.isOtherUserTyping.value
                        ? "typing..."
                        : (controller.isConnected.value
                              ? "Online"
                              : "Connecting..."),
                    style: TextStyle(
                      fontSize: 11,
                      color: controller.isOtherUserTyping.value
                          ? Colors.green
                          : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessageModel msg, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: isMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: isMe ? const Color(0xFF0084FF) : Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(isMe ? 18 : 2),
                      bottomRight: Radius.circular(isMe ? 2 : 18),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Text(
                    msg.content,
                    style: TextStyle(
                      color: isMe ? Colors.white : Colors.black87,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  DateFormat('hh:mm a').format(msg.createdAt),
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0), width: 1)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: msgController,
                maxLines: 4,
                minLines: 1,
                onChanged: (val) =>
                    controller.sendTypingStatus(val.trim().isNotEmpty),
                decoration: InputDecoration(
                  hintText: "Aa",
                  filled: true,
                  fillColor: const Color(0xFFF1F5F9),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Obx(
              () => IconButton(
                icon: Icon(
                  Icons.send,
                  color: controller.isConnected.value
                      ? const Color(0xFF0084FF)
                      : Colors.grey,
                  size: 28,
                ),
                onPressed: controller.isConnected.value ? _handleSend : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSend() {
    if (msgController.text.trim().isNotEmpty) {
      controller.sendMessage(msgController.text.trim());
      msgController.clear();
      controller.sendTypingStatus(false);
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    if (Get.isRegistered<InboxController>()) {
      Get.delete<InboxController>();
    }

    msgController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
