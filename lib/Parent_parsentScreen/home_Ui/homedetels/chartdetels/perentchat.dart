import 'package:first_project/Parent_parsentScreen/widget/nav_button/nav_button.dart';
import 'package:first_project/core/route/route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../Services/Controller_view/chat_list_controller.dart';

/// Parent-side chat list screen
class Perentchat extends StatelessWidget {
  const Perentchat({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize ChatListController
    final ChatListController controller = Get.put(ChatListController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Padding(
          padding: EdgeInsets.only(left: 30),
          child: Text(
            "Chat with tutor",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ),
        elevation: 0.5,
        backgroundColor: Colors.white,
        centerTitle: false,
      ),

      // Bottom navigation bar
      bottomNavigationBar: const NavButton(selectIndex: 2),

      body: Obx(() {
        // ---------------- Loading State ----------------
        if (controller.isLoading.value && controller.conversations.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.blue),
          );
        }

        // ---------------- Empty State ----------------
        if (controller.conversations.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => controller.onRefresh(),
            child: ListView(
              children: const [
                SizedBox(height: 200),
                Center(child: Text("No conversations found")),
              ],
            ),
          );
        }

        // ---------------- Conversation List ----------------
        return RefreshIndicator(
          onRefresh: () => controller.onRefresh(),
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
            itemCount: controller.conversations.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final chat = controller.conversations[index];

              // Extract data
              final String name = chat.otherUser.fullName;
              final String profile = chat.otherUser.profilePicture;
              final bool isUnread = chat.unreadCount > 0;

              return GestureDetector(
                onTap: () {
                  Get.toNamed(
                    AppRoute.chatScreen1,
                    arguments: {
                      'id': chat.id,
                      'name': name,
                      'profile': profile,
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB), // Light grey background like image
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      // ---------------- Profile Image ----------------
                      Stack(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.grey.shade200,
                              image: profile.isNotEmpty
                                  ? DecorationImage(
                                image: NetworkImage(profile),
                                fit: BoxFit.cover,
                              )
                                  : null,
                            ),
                            child: profile.isEmpty
                                ? const Icon(Icons.person,
                                color: Colors.grey, size: 30)
                                : null,
                          ),

                          // Online Status Dot
                          if (chat.otherUser.status == "active")
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(width: 12),

                      // ---------------- Name & Message ----------------
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold, // Bold Name
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              chat.lastMessage,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                color: isUnread
                                    ? Colors.black87
                                    : Colors.grey.shade500, // Lighter grey for message
                                fontWeight: isUnread
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ---------------- Time & Badge ----------------
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            controller.formatTime(chat.updatedAt),
                            style: TextStyle(
                              fontSize: 11,
                              color: isUnread
                                  ? const Color(0xFF22C55E) // Greenish if unread
                                  : Colors.grey,
                              fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          const SizedBox(height: 6),
                          if (isUnread)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: const BoxDecoration(
                                color: Color(0xFF2563EB), // Blue Badge
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                "${chat.unreadCount}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}