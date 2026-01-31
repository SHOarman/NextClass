import 'package:flutter/material.dart';
import 'package:get/get.dart';

//=============== CONTROLLERS ===================
import '../../../../../../Services/Controller_view/bokkingdetels_controller.dart';
import '../../../../../../Services/Controller_view/chatlogincontoller.dart';

//=============== ROUTES & UTILS ===================
import '../../../../../../core/route/route.dart';
import '../../../../../../unity/app_colors/app_gradient.dart';

//=============== WIDGETS ===================
import '../../../../../widget/back_slash/back_slash.dart';
import '../../../../../widget/custom_button/custom_button.dart';

class TutionAccpectpage1 extends StatefulWidget {
  const TutionAccpectpage1({super.key});

  @override
  State<TutionAccpectpage1> createState() => _TutionAccpectpage1State();
}

class _TutionAccpectpage1State extends State<TutionAccpectpage1> {
  // Toggle favorite state
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    // 1. Booking Controller (Put)
    final controller = Get.put(BookingDetailsController());

    // 2. Chat Logic Controller (Find - Global Binding থেকে)
    final chatLogic = Get.put(ChatLogicController());

    final data = controller.bookingData;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),

            // =============== TOP BAR ===============
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BackSlashButton(onTap: () => Get.back()),
                GestureDetector(
                  onTap: () => setState(() => isFavorite = !isFavorite),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.withValues(alpha: 0.1),
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : const Color(0xff2B2B2B),
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // =============== TUTOR IMAGE ===============
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  data.tutorDetails?.profilePicture ?? "",
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    'assets/backround/Frame 91.png',
                    width: 200,
                    height: 200,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // =============== VIEW TUTOR PROFILE ===============
            Center(
              child: OutlinedButton(
                onPressed: () {
                  if (data.tutorDetails != null) {
                    Get.toNamed(
                      AppRoute.viewtotureprofile,
                      arguments: data.tutorDetails,
                    );
                  }
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xff2563EB)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "View Tutor Profile",
                  style: TextStyle(
                    color: Color(0xff2563EB),
                    fontSize: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // =============== TUTOR NAME ===============
            Text(
              data.tutorDetails?.fullName ?? 'Unknown Tutor',
              style: const TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // =============== DETAILS SECTION ===============
            _buildDetailText(
              "Subject: ${data.classDetails?.properties?.subject ?? 'N/A'}",
            ),
            _buildDetailText(
              "Level: ${data.classDetails?.properties?.level ?? 'N/A'}",
            ),
            _buildDetailText("Student Name: ${data.studentName ?? 'N/A'}"),
            _buildDetailText(
              "Student Age: ${data.studentAge != null ? "${data.studentAge} Yrs" : 'N/A'}",
            ),
            _buildDetailText('Booking Date: ${data.bookingDate ?? 'N/A'}'),
            _buildDetailText(
              'Address: ${data.classDetails?.properties?.address ?? 'No Address'}',
            ),

            const SizedBox(height: 24),

            // =============== PRICE SECTION ===============
            Text(
              '\$${data.totalPrice ?? '0.00'}/monthly',
              style: const TextStyle(
                color: Color(0xff2563EB),
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            // =============== CANCEL BOOKING BUTTON ===============
            CustomSuperButton(
              text: 'Cancel booking',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              onTap: () =>
                  Get.toNamed(AppRoute.cancelModel, arguments: data.id),
              bgGradient: const LinearGradient(
                colors: [Color(0xff2563EB), Color(0xff2563EB)],
              ),
            ),

            const SizedBox(height: 16),

            // =============== CHAT WITH TUTOR BUTTON ===============
            Obx(() {
              bool isLoading = chatLogic.isChatLoading.value;

              return CustomSuperButton(
                text: isLoading ? "Opening..." : 'Chat with tutor',
                fontWeight: FontWeight.bold,
                fontSize: 18,
                onTap: isLoading
                    ? () {}
                    : () {
                  if (data.tutorDetails?.id != null) {
                    chatLogic.initiateChat(
                      receiverId: data.tutorDetails!.id!,
                      name: data.tutorDetails?.fullName ?? "Tutor",
                      profilePicture:
                      data.tutorDetails?.profilePicture ?? "",
                    );
                  } else {
                    Get.snackbar("Error", "Tutor information missing");
                  }
                },
                borderColor: const Color(0xff2563EB),
                textGradient: Appgradient.primaryGradient,
              );
            }),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Helper Widget for Detail Texts
  Widget _buildDetailText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xff2B2B2B),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}