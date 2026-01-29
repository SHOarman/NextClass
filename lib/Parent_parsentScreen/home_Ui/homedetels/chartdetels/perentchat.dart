import 'package:first_project/Parent_parsentScreen/widget/nav_button/nav_button.dart';
import 'package:first_project/core/route/route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Services/Controller_view/chat_list_controller.dart';

/// Parent-side chat list screen
/// ------------------------------------------------------------
/// - Displays all chat conversations
/// - Supports pull-to-refresh
/// - Shows unread count and online status
/// - Navigates to chat details screen on tap
class Perentchat extends StatelessWidget {
  const Perentchat({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize ChatListController
    // Get.put is used so the controller stays alive during refresh
    final ChatListController controller = Get.put(ChatListController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Chat with tutor",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        elevation: 0.5,
        backgroundColor: Colors.white,
        centerTitle: false,
      ),

      // Bottom navigation bar (Parent section index = 2)
      bottomNavigationBar: const NavButton(selectIndex: 2),

      body: Obx(() {
        // ---------------- Loading State ----------------
        // Show loader only when data is still loading and list is empty
        if (controller.isLoading.value && controller.conversations.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.blue),
          );
        }

        // ---------------- Empty State ----------------
        // If no conversations are found, show message with pull-to-refresh
        if (controller.conversations.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => controller.onRefresh(),
            child: ListView(
              children: [
                SizedBox(height: 200.h),
                const Center(child: Text("No conversations found")),
              ],
            ),
          );
        }

        // ---------------- Conversation List ----------------
        return RefreshIndicator(
          onRefresh: () => controller.onRefresh(),
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            itemCount: controller.conversations.length,
            separatorBuilder: (context, index) =>
                Divider(height: 1, indent: 75.w),
            itemBuilder: (context, index) {
              final chat = controller.conversations[index];

              // Extract server data from model (OtherUser object)
              final String name = chat.otherUser.fullName;
              final String profile = chat.otherUser.profilePicture;
              final bool isUnread = chat.unreadCount > 0;

              return ListTile(
                // Navigate to chat screen with required arguments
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

                contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),

                // ---------------- Profile + Online Status ----------------
                leading: Stack(
                  children: [
                    CircleAvatar(
                      radius: 28.r,
                      backgroundColor: Colors.grey.shade100,
                      backgroundImage:
                      profile.isNotEmpty ? NetworkImage(profile) : null,
                      child: profile.isEmpty
                          ? Icon(Icons.person,
                          color: Colors.grey, size: 30.r)
                          : null,
                    ),

                    // Online indicator (shown only if user is active)
                    if (chat.otherUser.status == "active")
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Container(
                          height: 12.r,
                          width: 12.r,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border:
                            Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),

                // ---------------- Title Row ----------------
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight:
                          isUnread ? FontWeight.bold : FontWeight.w600,
                        ),
                      ),
                    ),

                    // Last message time (formatted in controller)
                    Text(
                      controller.formatTime(chat.updatedAt),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: isUnread ? Colors.blue : Colors.grey,
                      ),
                    ),
                  ],
                ),

                // ---------------- Subtitle Row ----------------
                subtitle: Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: isUnread
                                ? Colors.black87
                                : Colors.grey.shade600,
                          ),
                        ),
                      ),

                      // Unread message badge
                      if (isUnread)
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            "${chat.unreadCount}",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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