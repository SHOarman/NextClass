import 'package:first_project/Parent_parsentScreen/auth_Screen/auth_controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../unity/app_colors/app_gradient.dart';
import '../../unity/string_static/strig_static/static_string.dart';
import '../widget/custom_textfield/custom_textfield.dart';
import '../widget/custom_button/custom_button.dart';

class CreatNewPassword extends StatelessWidget {
  const CreatNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    // ১. AuthController খুঁজে নেওয়া
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 120),

              Center(
                child: Text(
                  Staticstring.createnewpassword,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..shader = Appgradient.primaryGradient.createShader(
                        const Rect.fromLTWH(0, 0, 200, 0),
                      ),
                  ),
                ),
              ),

              SizedBox(height: 12),

              Center(
                child: Text(
                  Staticstring.createnewpasswordetesls,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: const Color(0xff888888),
                    fontSize: 12,
                  ),
                ),
              ),

              SizedBox(height: 44),

              // Password label
              Text(
                Staticstring.password,
                style: TextStyle(color: const Color(0xff2B2B2B), fontSize: 16),
              ),
              SizedBox(height: 12),

              // New Password field
              CustomPasswordFormField(
                hintText: '********',
                controller: authController.newPasswordController,
                iconPath: 'assets/icon/Frame (1).svg',
              ),

              SizedBox(height: 24),

              // Confirm Password label
              Text(
                Staticstring.confirmPassword,
                style: TextStyle(
                  color: const Color(0xff2B2B2B),
                  fontSize: 16.sp,
                ),
              ),
              SizedBox(height: 12),

              // Confirm Password field
              CustomPasswordFormField(
                hintText: '********',
                controller: authController.confirmNewPasswordController,
                iconPath: 'assets/icon/Frame (1).svg',
              ),

              SizedBox(height: 100),

              // ✅ Update Password Button with Loading Logic
              Obx(
                () => authController.isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xff2563EB),
                        ),
                      )
                    : CustomSuperButton(
                        text: Staticstring.updatePassword,
                        fontSize: 20,
                        onTap: () {
                          authController.setNewPassword();
                        },
                        bgGradient: Appgradient.primaryGradient,
                      ),
              ),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
