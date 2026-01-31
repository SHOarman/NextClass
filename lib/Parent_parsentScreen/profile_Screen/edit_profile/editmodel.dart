import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../unity/app_colors/app_gradient.dart';
import '../../widget/custom_textfield/custom_textfield.dart';
import '../../widget/custom_button/custom_button.dart';
import '../profileController/profile_controller.dart';

class EditModel extends StatelessWidget {
  const EditModel({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.put(ProfileController());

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

            const Text(
              'Full name',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),

            /// ===== TextField (controller connected)
            Simpletextfield(
              controller: profileController.editProfileController,
              hintText: 'Write here..',
            ),

            const SizedBox(height: 48),

            /// ===== Save Changes Button
            CustomSuperButton(
              text: 'Save Changes',
              bgGradient: Appgradient.primaryGradient,
              onTap: () {
                if (profileController.editProfileController.text.isNotEmpty) {
                  profileController.updateProfile();
                } else {
                  Get.snackbar(
                    "Required",
                    "Please enter your name",
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM,
                  );
                }
              },
            ),
            const SizedBox(height: 16),

            /// ===== Close Button
            CustomSuperButton(
              text: 'Close',
              textGradient: Appgradient.primaryGradient,
              borderColor: Appgradient.pramary1,
              onTap: () {
                Get.back();
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}