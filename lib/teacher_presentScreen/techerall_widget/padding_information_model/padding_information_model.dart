import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../Parent_parsentScreen/widget/custom_button/custom_button.dart';
import '../../../Services/Controller_view/chatlogintechercontroller.dart';
import '../../../Services/Controller_view/confirm_booking_controller.dart';
import '../../../Services/model_class/bokkingmodelclass.dart';
import '../../../unity/app_colors/app_gradient.dart';

//======================== Main Padding Information Dialog ========================
class Paddinginpormationmodel extends StatelessWidget {

  final VoidCallback reject;
  final VoidCallback chat;
  final VoidCallback? accept; // optional
  final BookingModel booking;

  const Paddinginpormationmodel({
    super.key,
    required this.reject,
    required this.chat,
    this.accept,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    // Controller Injection
    final ConfirmBookingController confirmController = Get.put(ConfirmBookingController());
    final chatLogic = Get.put(ChatLogicControllertecher());

    // Student Info Logic
    String studentName = booking.studentName ?? "N/A";
    String studentAge = (booking.studentAge != null && booking.studentAge! > 0)
        ? "${booking.studentAge} years old"
        : "N/A";

    final int? parentId = booking.parent ?? booking.parentDetails?.id;
    final String parentName = booking.parentDetails?.fullName ?? "Parent";
    final String parentImage = booking.parentDetails?.profilePicture ?? "";

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      width: 440.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Center(
            child: Text(
              'Student Information',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 35.h),

          // Info Tiles
          _buildInfoTile('What is the student name?', studentName),
          SizedBox(height: 24.h),
          _buildInfoTile('What is the student age?', studentAge),
          SizedBox(height: 40.h),

          // Reject & Accept buttons Row
          Row(
            children: [
              // Reject Button
              Expanded(
                child: CustomSuperButton(
                  text: 'Reject',
                  onTap: reject,
                  borderColor: Colors.red,
                  textColor: Colors.red,
                ),
              ),
              SizedBox(width: 8.w),

              // Accept Button (with Loading)
              Expanded(
                child: Obx(
                      () => CustomSuperButton(
                    text: confirmController.isLoading.value
                        ? 'Wait...'
                        : 'Accept Request',
                    onTap: confirmController.isLoading.value
                        ? () {}
                        : () {
                      if (booking.id != null) {
                        confirmController.confirmBooking(booking.id!, context);
                      }
                    },
                    bgGradient: const LinearGradient(
                      colors: [Color(0xff2563EB), Color(0xff2563EB)],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),

          // Chat with parent Button (with Logic)
          Obx(() {
            bool isLoading = chatLogic.isChatLoading.value;

            return CustomSuperButton(
              text: isLoading ? "Opening..." : 'Chat with parent',

              onTap: isLoading
                  ? () {}
                  : () {
                if (parentId != null) {
                  chatLogic.initiateChat(
                      receiverId: parentId,
                      name: parentName,
                      profilePicture: parentImage
                  );
                } else {
                  Get.snackbar("Error", "Parent information missing");
                }
              },

              // স্টাইলিং
              borderColor: const Color(0xff2563EB),
              textColor: const Color(0xff2563EB),
            );
          })
        ],
      ),
    );
  }

  // Helper Widget
  Widget _buildInfoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: const Color(0xff888888), fontSize: 14.sp)),
        SizedBox(height: 8.h),
        Text(
          value,
          style: TextStyle(color: Colors.black, fontSize: 16.sp, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}








//======================== Extra Buttons Dialog ========================




class Extrabuttonpaddinginpormationmodel extends StatelessWidget {
  final VoidCallback ontap1;
  final VoidCallback ontap2;
  final String buttonname1;
  final String buttonname2;
  final BookingModel bookingData;

  const Extrabuttonpaddinginpormationmodel({
    super.key,
    required this.ontap1,
    required this.ontap2,
    required this.buttonname1,
    required this.buttonname2,
    required this.bookingData,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ 1. Chat Controller Injection
    final chatLogic = Get.put(ChatLogicControllertecher());

    // Student Data
    String studentName = bookingData.studentName ?? "N/A";
    String studentAge = (bookingData.studentAge != null && bookingData.studentAge! > 0)
        ? "${bookingData.studentAge} years old"
        : "N/A";

    // ✅ 2. Parent Data Extraction (For Chat)
    // আপনার মডেলে 'parent' হলো ID এবং 'parentDetails' হলো অবজেক্ট
    final int? parentId = bookingData.parent ?? bookingData.parentDetails?.id;
    final String parentName = bookingData.parentDetails?.fullName ?? "Parent";
    final String parentImage = bookingData.parentDetails?.profilePicture ?? "";

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Center(
            child: Text(
              'Student Information',
              style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Appgradient.textColor
              ),
            ),
          ),
          SizedBox(height: 35.h),

          // Info Tiles
          _buildInfoTile('What is the student name?', studentName),
          SizedBox(height: 24.h),
          _buildInfoTile('What is the student age?', studentAge),
          SizedBox(height: 35.h),

          // Button 1 (সাধারণত Accept/View)
          CustomSuperButton(
            text: buttonname1,
            onTap: ontap1,
            bgGradient: const LinearGradient(
                colors: [Color(0xff2563EB), Color(0xff2563EB)]
            ),
          ),

          SizedBox(height: 12.h),

          // ✅ Button 2 (Chat Button with Logic)
          Obx(() {
            bool isLoading = chatLogic.isChatLoading.value;

            return CustomSuperButton(
              // লোডিং হলে টেক্সট চেঞ্জ হবে
              text: isLoading ? "Opening..." : buttonname2,

              // চ্যাট লজিক ইন্টিগ্রেশন
              onTap: isLoading
                  ? () {}
                  : () {
                if (parentId != null) {
                  chatLogic.initiateChat(
                      receiverId: parentId,
                      name: parentName,
                      profilePicture: parentImage
                  );
                } else {
                  Get.snackbar("Error", "Parent information missing");
                }
              },

              borderColor: const Color(0xff2563EB),
              textGradient: const LinearGradient(
                  colors: [Color(0xff2563EB), Color(0xff2563EB)]
              ),
            );
          }),
        ],
      ),
    );
  }

  // Helper Widget
  Widget _buildInfoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            label,
            style: TextStyle(
                color: const Color(0xff888888),
                fontSize: 14.sp
            )
        ),
        SizedBox(height: 8.h),
        Text(
            value,
            style: TextStyle(
                color: Appgradient.textColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600
            )
        ),
      ],
    );
  }
}

//======================== Rejection Dialog ========================
class Rejecationpaddinginpormationmodel extends StatelessWidget {
  final VoidCallback ontap1;
  final VoidCallback ontap2;
  final String buttonname1;
  final String buttonname2;
  final BookingModel bookingData;
  final bool isLoading;

  const Rejecationpaddinginpormationmodel({
    super.key,
    required this.ontap1,
    required this.ontap2,
    required this.buttonname1,
    required this.buttonname2,
    required this.bookingData,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    String studentName = bookingData.studentName ?? "N/A";
    String studentAge = (bookingData.studentAge != null && bookingData.studentAge! > 0)
        ? "${bookingData.studentAge} years old"
        : "N/A";

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16.r)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Student Information',
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: Appgradient.textColor),
            ),
          ),
          SizedBox(height: 35.h),
          _buildInfoTile('What is the student name?', studentName),
          SizedBox(height: 24.h),
          _buildInfoTile('What is the student age?', studentAge),
          SizedBox(height: 35.h),

          // Action button
          CustomSuperButton(text: buttonname1, onTap: ontap1, isLoading: isLoading, bgGradient: const LinearGradient(colors: [Color(0xff2563EB), Color(0xff2563EB)])),
          SizedBox(height: 12.h),
          CustomSuperButton(text: buttonname2, onTap: ontap2, borderColor: Colors.red, textColor: Colors.red),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: const Color(0xff888888), fontSize: 14.sp)),
        SizedBox(height: 8.h),
        Text(value, style: TextStyle(color: Appgradient.textColor, fontSize: 16.sp, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
