import 'package:flutter/material.dart';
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
    final ConfirmBookingController confirmController =
    Get.put(ConfirmBookingController());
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      width: 440,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Center(
            child: Text(
              'Student Information',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 35),

          // Info Tiles
          _buildInfoTile('What is the student name?', studentName),
          const SizedBox(height: 24),
          _buildInfoTile('What is the student age?', studentAge),
          const SizedBox(height: 40),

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
              const SizedBox(width: 8),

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
                        confirmController.confirmBooking(
                            booking.id!, context);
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
          const SizedBox(height: 14),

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
                      profilePicture: parentImage);
                } else {
                  Get.snackbar("Error", "Parent information missing");
                }
              },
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
        Text(label,
            style: const TextStyle(color: Color(0xff888888), fontSize: 14)),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),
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
    final chatLogic = Get.put(ChatLogicControllertecher());

    String studentName = bookingData.studentName ?? "N/A";
    String studentAge =
    (bookingData.studentAge != null && bookingData.studentAge! > 0)
        ? "${bookingData.studentAge} years old"
        : "N/A";

    final int? parentId = bookingData.parent ?? bookingData.parentDetails?.id;
    final String parentName = bookingData.parentDetails?.fullName ?? "Parent";
    final String parentImage = bookingData.parentDetails?.profilePicture ?? "";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Appgradient.textColor),
            ),
          ),
          const SizedBox(height: 35),

          // Info Tiles
          _buildInfoTile('What is the student name?', studentName),
          const SizedBox(height: 24),
          _buildInfoTile('What is the student age?', studentAge),
          const SizedBox(height: 35),

          // Button 1
          CustomSuperButton(
            text: buttonname1,
            onTap: ontap1,
            bgGradient: const LinearGradient(
                colors: [Color(0xff2563EB), Color(0xff2563EB)]),
          ),

          const SizedBox(height: 12),

          // Button 2 (Chat Button with Logic)
          Obx(() {
            bool isLoading = chatLogic.isChatLoading.value;

            return CustomSuperButton(
              text: isLoading ? "Opening..." : buttonname2,
              onTap: isLoading
                  ? () {}
                  : () {
                if (parentId != null) {
                  chatLogic.initiateChat(
                      receiverId: parentId,
                      name: parentName,
                      profilePicture: parentImage);
                } else {
                  Get.snackbar("Error", "Parent information missing");
                }
              },
              borderColor: const Color(0xff2563EB),
              textGradient: const LinearGradient(
                  colors: [Color(0xff2563EB), Color(0xff2563EB)]),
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
        Text(label,
            style: const TextStyle(color: Color(0xff888888), fontSize: 14)),
        const SizedBox(height: 8),
        Text(value,
            style: TextStyle(
                color: Appgradient.textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600)),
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
    String studentAge =
    (bookingData.studentAge != null && bookingData.studentAge! > 0)
        ? "${bookingData.studentAge} years old"
        : "N/A";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Student Information',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Appgradient.textColor),
            ),
          ),
          const SizedBox(height: 35),
          _buildInfoTile('What is the student name?', studentName),
          const SizedBox(height: 24),
          _buildInfoTile('What is the student age?', studentAge),
          const SizedBox(height: 35),

          // Action button
          CustomSuperButton(
              text: buttonname1,
              onTap: ontap1,
              isLoading: isLoading,
              bgGradient: const LinearGradient(
                  colors: [Color(0xff2563EB), Color(0xff2563EB)])),
          const SizedBox(height: 12),
          CustomSuperButton(
              text: buttonname2,
              onTap: ontap2,
              borderColor: Colors.red,
              textColor: Colors.red),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: Color(0xff888888), fontSize: 14)),
        const SizedBox(height: 8),
        Text(value,
            style: TextStyle(
                color: Appgradient.textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600)),
      ],
    );
  }
}