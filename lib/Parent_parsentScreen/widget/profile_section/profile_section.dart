// import 'dart:io';
// import 'package:first_project/Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:first_project/core/route/general_controller/location_controller.dart';
//
// import '../../../Services/api_Services/api_services.dart';
//
// class Profilesecation extends StatelessWidget {
//   const Profilesecation({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // 1. Initialize Profile Controller
//     final ProfileController profileController = Get.put(ProfileController());
//
//     // 2. Initialize User Location Controller
//     final UserLocationController locationController = Get.put(
//       UserLocationController(),
//     );
//
//     return Container(
//       // Reduced padding slightly to maintain proper top spacing
//       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Obx(() {
//             ImageProvider imageProvider;
//
//             if (profileController.hasImage) {
//               imageProvider = FileImage(
//                 File(profileController.pickedImage.value!.path),
//               );
//             }
//             else if (profileController.profileImgUrl.value.isNotEmpty) {
//               String imgUrl = profileController.profileImgUrl.value;
//
//               if (!imgUrl.startsWith('http')) {
//                 imgUrl = "${ApiServices.baseUrl}$imgUrl";
//               }
//               imageProvider = NetworkImage(imgUrl);
//             }
//             else {
//               imageProvider = const AssetImage(
//                 'assets/backround/Rectangle 5040.png',
//               );
//             }
//
//             return Container(
//               height: 50,
//               width: 50,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.grey[200],
//                 image: DecorationImage(fit: BoxFit.cover, image: imageProvider),
//               ),
//             );
//           }),
//
//           SizedBox(width: 12),
//
//           // User name and location section
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Display user's name
//                 Obx(
//                   () => Text(
//                     "Hi, ${profileController.fullName.value}",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: const Color(0xff121212),
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 SizedBox(height: 4),
//
//                 Obx(
//                   () => Text(
//                     locationController.isLoading.value
//                         ? "Locating..."
//                         : locationController.currentAddress.value.isEmpty
//                         ? "Location not found"
//                         : locationController.currentAddress.value,
//                     style: TextStyle(fontSize: 14, color: Colors.grey),
//                     overflow: TextOverflow.ellipsis,
//                     maxLines: 1,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           GestureDetector(
//             onTap: () {
//               // Navigate to notification screen
//               // Get.toNamed(AppRoute.notifications);
//             },
//             child: Container(
//               height: 45,
//               width: 45,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withValues(alpha: 0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   Icon(
//                     Icons.notifications_none_rounded,
//                     color: const Color(0xff121212),
//                     size: 26,
//                   ),
//                   Positioned(
//                     right: 12,
//                     top: 12,
//                     child: Container(
//                       height: 8,
//                       width: 8,
//                       decoration: const BoxDecoration(
//                         color: Colors.red,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//
//         ],
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:first_project/Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:first_project/core/route/general_controller/location_controller.dart';

// আপনার তৈরি করা নতুন Notification Controller ইমপোর্ট করুন
import '../../../Services/api_Services/api_services.dart';
import '../../../core/route/route.dart';
import '../../../notificationScreen/notification controller.dart';

class Profilesecation extends StatelessWidget {
  const Profilesecation({super.key});

  @override
  Widget build(BuildContext context) {
    // ১. কন্ট্রোলারগুলো ইনিশিয়ালাইজ করা
    final ProfileController profileController = Get.put(ProfileController());
    final UserLocationController locationController = Get.put(UserLocationController());

    // নোটিফিকেশন কন্ট্রোলার কল করা
    final NotificationController notificationController = Get.put(NotificationController());

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // --- প্রোফাইল ইমেজ সেকশন ---
          Obx(() {
            ImageProvider imageProvider;
            if (profileController.hasImage) {
              imageProvider = FileImage(File(profileController.pickedImage.value!.path));
            } else if (profileController.profileImgUrl.value.isNotEmpty) {
              String imgUrl = profileController.profileImgUrl.value;
              if (!imgUrl.startsWith('http')) {
                imgUrl = "${ApiServices.baseUrl}$imgUrl";
              }
              imageProvider = NetworkImage(imgUrl);
            } else {
              imageProvider = const AssetImage('assets/backround/Rectangle 5040.png');
            }

            return Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[200],
                image: DecorationImage(fit: BoxFit.cover, image: imageProvider),
              ),
            );
          }),

          const SizedBox(width: 12),

          // --- ইউজার নেম এবং লোকেশন সেকশন ---
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(() => Text(
                  "Hi, ${profileController.fullName.value}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff121212),
                  ),
                  overflow: TextOverflow.ellipsis,
                )),
                const SizedBox(height: 4),
                Obx(() => Text(
                  locationController.isLoading.value
                      ? "Locating..."
                      : locationController.currentAddress.value.isEmpty
                      ? "Location not found"
                      : locationController.currentAddress.value,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                )),
              ],
            ),
          ),

          // --- নোটিফিকেশন বেল সেকশন ---
          GestureDetector(
            onTap: () {

              Get.toNamed(AppRoute.notificationScreen);
            },
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    color: Color(0xff121212),
                    size: 26,
                  ),
                  // যদি আনরিড (Unread) নোটিফিকেশন থাকে তবেই রেড ডট দেখাবে
                  Obx(() {
                    if (notificationController.unreadCount.value > 0) {
                      return Positioned(
                        right: 12,
                        top: 12,
                        child: Container(
                          height: 8,
                          width: 8,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}