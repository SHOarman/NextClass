import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../unity/app_colors/app_gradient.dart';
import '../../widget/back_slash/back_slash.dart';
import '../../widget/custom_button/custom_button.dart';
import '../profileController/profile_controller.dart';
import 'package:first_project/core/route/route.dart';
import '../../../Services/api_Services/api_services.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.put(ProfileController());

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),

            /// ===== Back Button
            BackSlashButton(
              onTap: () {
                Get.back();
              },
            ),

            const SizedBox(height: 62),

            /// ===== Profile Image with Edit Icon (Stack)
            Center(
              child: Stack(
                children: [
                  // 1. Main Profile Image
                  GestureDetector(
                    onTap: () {
                      profileController.pickImg();
                    },
                    child: Obx(() {
                      ImageProvider imageProvider;

                      // --- Image Logic ---
                      if (profileController.hasImage) {
                        // Local File
                        imageProvider = FileImage(
                          File(profileController.pickedImage.value!.path),
                        );
                      } else if (profileController
                          .profileImgUrl
                          .value
                          .isNotEmpty) {
                        // Network Image
                        String imgUrl = profileController.profileImgUrl.value;
                        if (!imgUrl.startsWith('http')) {
                          imgUrl = "${ApiServices.baseUrl}$imgUrl";
                        }
                        imageProvider = NetworkImage(imgUrl);
                      } else {
                        // Default Asset
                        imageProvider = const AssetImage(
                          'assets/backround/profile.png',
                        );
                      }
                      // -------------------

                      return Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              spreadRadius: 2,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: imageProvider,
                          ),
                        ),
                      );
                    }),
                  ),

                  // 2. Camera Icon Overlay
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => profileController.pickImg(),
                      child: Container(
                        height: 35,
                        width: 35,
                        decoration: const BoxDecoration(
                          color: Color(0xff2563EB),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icon/camfra.svg',
                            height: 20,
                            width: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            const Text(
              'Basic info',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xff2B2B2B),
              ),
            ),
            const SizedBox(height: 28),

            /// ===== Name Field (Reactive) =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Full name',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff888888),
                  ),
                ),
                const SizedBox(width: 10),
                Obx(
                      () => Text(
                    profileController.fullName.value,
                    style: const TextStyle(
                      color: Color(0xff888888),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            /// ===== email Field (Reactive) =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'email',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff888888),
                  ),
                ),
                const SizedBox(width: 10),
                Obx(
                      () => Text(
                    profileController.email.value,
                    style: const TextStyle(
                      color: Color(0xff888888),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 118),

            /// ===== Edit Profile Button =====
            CustomSuperButton(
              text: 'Edit Profile',
              onTap: () {
                profileController.loadCurrentData();
                Get.toNamed(AppRoute.editmodel);
              },
              bgGradient: Appgradient.primaryGradient,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}