import 'dart:io';
import 'package:first_project/Parent_parsentScreen/widget/custom_button/custom_button.dart';
import 'package:first_project/core/route/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
import '../../../Parent_parsentScreen/widget/back_slash/back_slash.dart';
import '../../../unity/app_colors/app_gradient.dart';
// ✅ controller & Service Import
import '../../../Services/api_Services/api_services.dart';

class EditProfile2 extends StatelessWidget {
  const EditProfile2({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Controller initialization
    final ProfileController profileController = Get.put(ProfileController());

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

            /// ===== Profile Image (Dynamic) =====
            Center(
              child: Stack(
                children: [
                  Obx(() {
                    ImageProvider imageProvider;

                    // 1. Local File (if picked)
                    if (profileController.hasImage) {
                      imageProvider = FileImage(
                        File(profileController.pickedImage.value!.path),
                      );
                    }
                    // 2. Server Image (if exists)
                    else if (profileController.profileImgUrl.value.isNotEmpty) {
                      String imgUrl = profileController.profileImgUrl.value;
                      if (!imgUrl.startsWith('http')) {
                        imgUrl = "${ApiServices.baseUrl}$imgUrl";
                      }
                      imageProvider = NetworkImage(imgUrl);
                    }
                    // 3. Default Image
                    else {
                      imageProvider = const AssetImage(
                        'assets/backround/profile.png',
                      );
                    }

                    return Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                    );
                  }),

                  /// Edit icon overlay
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // Call image picker
                        profileController.pickImg();
                      },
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

            /// ===== Section Title
            const Text(
              'Basic info',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xff2B2B2B),
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'Bio',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            /// ===== ✅ DYNAMIC BIO SHOWING HERE =====
            Obx(
                  () => Text(
                profileController.bio.value, // Showing Bio from controller
                style: const TextStyle(color: Color(0xff555555), height: 1.5),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Personal Details',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),

            /// ===== ✅ DYNAMIC NAME =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Full name',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff888888),
                  ),
                ),
                const SizedBox(width: 10),

                // Name from controller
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

            /// ===== ✅ DYNAMIC EMAIL =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'email',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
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

            CustomSuperButton(
              text: 'Edit Profile',
              onTap: () {
                Get.toNamed(AppRoute.editmodel2);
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