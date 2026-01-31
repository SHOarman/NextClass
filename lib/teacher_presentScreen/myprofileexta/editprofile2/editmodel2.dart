import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
import '../../../Parent_parsentScreen/widget/custom_textfield/custom_textfield.dart';
import '../../../Parent_parsentScreen/widget/custom_button/custom_button.dart';
import '../../../unity/app_colors/app_gradient.dart';

class EditModel2 extends StatelessWidget {
  const EditModel2({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Edit Profile',
                style: TextStyle(
                  color: Color(0xff2B2B2B),
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 48),

            /// ===== Full Name Label
            const Text(
              'Full name',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            /// ===== Name TextField =====
            Simpletextfield(
              controller: controller.editProfileController,
              hintText: 'Write here..',
            ),

            const SizedBox(height: 16),

            /// ===== Bio Label
            const Text(
              'Bio',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            /// ===== Bio TextField =====
            Customdetesl(
              controller: controller.bioController,
              hintText: 'Write here..',
            ),

            const SizedBox(height: 48),

            /// ===== Save Changes Button =====
            CustomSuperButton(
              text: 'Save Changes',
              bgGradient: Appgradient.primaryGradient,
              onTap: () {
                if (controller.editProfileController.text.isNotEmpty) {
                  controller.updateProfile();
                } else {
                  Get.snackbar(
                    "Error",
                    "Please enter your name",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}