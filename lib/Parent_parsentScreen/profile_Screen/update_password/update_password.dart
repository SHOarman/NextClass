import 'package:first_project/Parent_parsentScreen/profile_Screen/profileController/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import '../../../unity/app_colors/app_gradient.dart';
import '../../../unity/string_static/strig_static/static_string.dart';
import '../../widget/custom_textfield/custom_textfield.dart';
import '../../widget/custom_button/custom_button.dart';

class UpdatePassword extends StatelessWidget {
  const UpdatePassword({super.key});

  @override
  Widget build(BuildContext context) {
    //====================controllercall===========================================

    final ProfileController authController = Get.put(ProfileController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 120),

              Center(
                child: Text(
                  'UpdatePassword',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..shader = Appgradient.primaryGradient.createShader(
                        const Rect.fromLTWH(0, 0, 0, 0),
                      ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Center(
                child: Text(
                  'For change your password you have to filled all information.',
                  style: TextStyle(color: Color(0xff888888), fontSize: 12),
                ),
              ),

              const SizedBox(height: 80),

              /// ===============================email label
              const Text(
                'Current Password',
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),
              const SizedBox(height: 12),

              /// ====================================email field
              CustomPasswordFormField(
                hintText: '********',
                controller: authController.currentPassController,
                iconPath: 'assets/icon/Frame (1).svg',
              ),

              const SizedBox(height: 24),

              ///================================ Password label
              const Text(
                'New Password',
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),
              const SizedBox(height: 12),

              /// Password field
              CustomPasswordFormField(
                hintText: '********',
                controller: authController.changeNewPassController,
                iconPath: 'assets/icon/Frame (1).svg',
              ),

              const SizedBox(height: 100),

              /// Login button
              CustomSuperButton(
                text: Staticstring.updatePassword,
                fontSize: 20,
                onTap: () {
                  authController.changePassword();
                },
                bgGradient: Appgradient.primaryGradient,
              ),
            ],
          ),
        ),
      ),
    );
  }
}