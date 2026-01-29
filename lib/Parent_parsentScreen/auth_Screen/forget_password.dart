import 'package:first_project/Parent_parsentScreen/auth_Screen/auth_controller/auth_controller.dart';
import 'package:first_project/Parent_parsentScreen/widget/custom_textfield/custom_textfield.dart';
import 'package:first_project/Parent_parsentScreen/widget/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart'; // Get.put এবং Obx এর জন্য

import '../../unity/app_colors/app_gradient.dart';
import '../../unity/string_static/strig_static/static_string.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    // কন্ট্রোলার ইনজেক্ট করা
    final AuthController authController = Get.put(AuthController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 150.h), // হাইট কিছুটা অ্যাডজাস্ট করা হয়েছে
                Center(
                  child: Text(
                    Staticstring.forgotpassword,
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff2563EB),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                Center(
                  child: Text(
                    Staticstring.forgetdetels,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: const Color(0xff888888), fontSize: 12.sp),
                  ),
                ),

                SizedBox(height: 40.h),
                Text(
                  "Email",
                  style: TextStyle(color: const Color(0xff2B2B2B), fontSize: 16.sp),
                ),
                SizedBox(height: 12.h),

                CustomTextField(
                  hintText: 'Enter your email...',
                  controller: authController.forgetPasswordController,
                  iconPath: "assets/icon/Frame.svg",
                  enableValidation: true,
                  keyboardType: TextInputType.emailAddress,
                ),

                SizedBox(height: 64.h),

                // ✅ Send Code Button with Loading Logic
                Obx(() => authController.isLoading.value
                    ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xff2563EB),
                  ),
                )
                    : CustomSuperButton(
                  text: Staticstring.sendCode,
                  fontSize: 20.sp,
                  textColor: Colors.white,
                  onTap: () {
                    authController.forgetPassword();
                  },
                  bgGradient: Appgradient.primaryGradient,
                )),

                SizedBox(height: 16.h),

                // Back to Sign In Button
                CustomSuperButton(
                  text: Staticstring.backtosignin,
                  fontSize: 20.sp,
                  textColor: const Color(0xff2563EB),
                  onTap: () {
                    Get.back();
                  },
                  bgColor: Colors.white,
                  borderColor: const Color(0xff2563EB),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}