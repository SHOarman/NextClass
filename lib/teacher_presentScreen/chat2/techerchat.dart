import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Services/Controller_view/chat_list_controller.dart';
import '../../../../core/route/route.dart';
import 'package:first_project/teacher_presentScreen/techerall_widget/nav_button/nav_button.dart';

class Techerchat extends StatelessWidget {
  const Techerchat({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize ChatListController (creates if not already registered)
    final ChatListController controller = Get.put(ChatListController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Chat with parent',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      bottomNavigationBar: const NavButton2(selectIndex: 3),
      body: Obx(() {
        // 1) Show loading indicator while initial data is being fetched
        if (controller.isLoading.value && controller.conversations.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.blue),
          );
        }

        // 2) Empty state when there are no conversations
        if (controller.conversations.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: ListView(
              children: [
                SizedBox(height: 200.h),
                Center(
                  child: Text(
                    'No messages from parents yet',
                    style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  ),
                ),
              ],
            ),
          );
        }

        // 3) Render conversation list
        return RefreshIndicator(
          onRefresh: controller.onRefresh,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            itemCount: controller.conversations.length,
            separatorBuilder: (_, __) => Divider(
              height: 1,
              color: Colors.grey.shade100,
              indent: 75.w,
            ),
            itemBuilder: (context, index) {
              final chat = controller.conversations[index];

              // Map data from the OtherUser model
              final String name = chat.otherUser.fullName;
              final String profile = chat.otherUser.profilePicture;
              final bool isUnread = chat.unreadCount > 0;

              return ListTile(
                // Navigate to chat details screen with required arguments
                onTap: () {
                  Get.toNamed(
                    AppRoute.chat2,
                    arguments: {
                      'id': chat.id,
                      'name': name,
                      'profile': profile,
                    },
                  );
                },
                contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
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

                    // Online status indicator (based on server status)
                    if (chat.otherUser.status == 'active')
                      Positioned(
                        right: 2,
                        bottom: 2,
                        child: Container(
                          height: 12.r,
                          width: 12.r,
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
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      controller.formatTime(chat.updatedAt),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: isUnread ? Colors.blue : Colors.grey,
                      ),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.lastMessage.isNotEmpty
                              ? chat.lastMessage
                              : 'No message yet',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: isUnread
                                ? Colors.black87
                                : Colors.grey.shade600,
                            fontWeight: isUnread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                        ),
                      ),

                      // Unread message badge
                      if (isUnread)
                        Container(
                          margin: EdgeInsets.only(left: 8.w),
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            chat.unreadCount.toString(),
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
