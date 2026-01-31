import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../Services/Controller_view/inbox_controller.dart';
import '../../../../Services/model_class/chat_models.dart';

class Chat2 extends StatefulWidget {
  const Chat2({super.key});

  @override
  State<Chat2> createState() => _Chat2ScreenState();
}

class _Chat2ScreenState extends State<Chat2> {
  // Inject InboxController using GetX
  final InboxController controller = Get.put(InboxController());

  // Text controller for message input
  final TextEditingController msgController = TextEditingController();

  // Scroll controller for pagination & auto-scroll
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Pagination listener: load older messages when reaching top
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
          // ================= Messages List =================
          Expanded(
            child: Obx(() {
              // Initial loading state
              if (controller.isLoading.value && controller.messages.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                reverse: true, // Latest message stays at bottom
                itemCount:
                controller.messages.length +
                    (controller.isLoadMore.value ? 1 : 0),

                itemBuilder: (context, index) {
                  if (index == controller.messages.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  }

                  final msg = controller.messages[index];
                  final int myId = controller.currentUserId.value;
                  final bool isMe = (msg.sender == myId);

                  return Container(
                    key: ValueKey(msg.id),
                    child: _buildMessageBubble(msg, isMe),
                  );
                },
              );
            }),
          ),

          // ================= Input Area =================
          _buildInputArea(),
        ],
      ),
    );
  }

  // ================= App Bar =================
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      leading: IconButton(
        onPressed: () {
          Get.back();
        },
        icon: const Icon(Icons.arrow_back_ios),
        color: const Color(0xFF2563EB),
      ),
      title: Row(
        children: [
          // User avatar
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

          // User name & status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                      () => Text(
                    controller.userName.value,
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
                        ? 'typing...'
                        : (controller.isConnected.value
                        ? 'Online'
                        : 'Connecting...'),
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

  // ================= Message Bubble =================
  Widget _buildMessageBubble(ChatMessageModel msg, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            margin: EdgeInsets.only(
              top: 5,
              bottom: 2,
              left: isMe ? 60 : 0,
              right: isMe ? 0 : 60,
            ),
            constraints: BoxConstraints(maxWidth: Get.width * 0.75),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF2563EB) : Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isMe ? 16 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 16),
              ),
            ),
            child: Text(
              msg.content,
              style: TextStyle(
                color: isMe ? Colors.white : Colors.black87,
                fontSize: 14,
              ),
            ),
          ),

          // Message time
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat('hh:mm a').format(msg.createdAt),
                  style: const TextStyle(fontSize: 9, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= Input Area =================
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
                onChanged: (val) =>
                    controller.sendTypingStatus(val.trim().isNotEmpty),
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  fillColor: const Color(0xFFF1F5F9),
                  filled: true,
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
            IconButton(
              icon: const Icon(Icons.send, color: Color(0xFF2563EB)),
              onPressed: () {
                if (msgController.text.trim().isNotEmpty) {
                  controller.sendMessage(msgController.text.trim());
                  msgController.clear();
                  controller.sendTypingStatus(false);

                  // Auto-scroll to latest message
                  _scrollController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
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