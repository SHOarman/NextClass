import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ✅ Chat Controller Import
import '../../../../../../Services/Controller_view/chatlogincontoller.dart';

import '../../../../../../core/route/route.dart';
import '../../../../../../unity/app_colors/app_gradient.dart';
import '../../../../widget/back_slash/back_slash.dart';
import '../../../../widget/custom_button/custom_button.dart';

//==================== TUITION REJECTION DETAILS PAGE ==================

class Tusionrejestiondetels extends StatefulWidget {
  const Tusionrejestiondetels({super.key});

  @override
  State<Tusionrejestiondetels> createState() => _Tusionrejestiondetels();
}

class _Tusionrejestiondetels extends State<Tusionrejestiondetels> {
  // Controls favorite (heart) icon state
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    //==================== RECEIVE ARGUMENTS ===========================
    final dynamic data = Get.arguments;

    // ✅ Chat Logic Controller (Get.put or Get.find)
    final chatLogic = Get.put(ChatLogicController());

    //==================== DATA MAPPING ================================
    final String tutorName = data?.tutorDetails?.fullName ?? 'Unknown Tutor';
    final String subject = data?.classDetails?.properties?.subject ?? 'Subject';
    final String classLevel = data?.classDetails?.properties?.level ?? 'N/A';
    final String address =
        data?.classDetails?.properties?.address ?? 'Location not specified';
    final String price = data?.totalPrice?.toString() ?? '0.00';
    final String bio =
        data?.tutorDetails?.profile?.bio ?? "No description available.";
    final double rating = data?.tutorDetails?.profile?.averageRating ?? 0.0;

    //==================== PROFILE IMAGE LOGIC =========================
    final String profileImage = (data?.tutorDetails?.profilePicture != null &&
        data!.tutorDetails!.profilePicture!.isNotEmpty)
        ? data.tutorDetails!.profilePicture!
        : 'assets/backround/Frame 91.png';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //==================== TOP BAR ===============================
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BackSlashButton(onTap: () => Get.back()),
                IconButton(
                  onPressed: () => setState(() => isFavorite = !isFavorite),
                  icon: Icon(
                    Icons.favorite,
                    color: isFavorite ? Colors.red : const Color(0xff2B2B2B),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            //==================== TUTOR IMAGE ===========================
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: profileImage.startsWith('http')
                    ? Image.network(
                  profileImage,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset(
                        'assets/backround/boking1.png',
                        width: 200,
                        height: 200,
                      ),
                )
                    : Image.asset(
                  profileImage,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 12),

            //==================== VIEW PROFILE BUTTON ===================
            Center(
              child: OutlinedButton(
                onPressed: () => Get.toNamed(
                  AppRoute.viewtotureprofile,
                  arguments: data?.tutorDetails,
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xffDBDBDB), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'View Tutor Profile',
                  style: TextStyle(color: Color(0xff2563EB)),
                ),
              ),
            ),

            const SizedBox(height: 24),

            //==================== NAME & RATING =========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  tutorName,
                  style: const TextStyle(
                    color: Color(0xff2B2B2B),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Color(0xffFFC107),
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rating.toString(),
                      style: const TextStyle(
                        color: Color(0xff2B2B2B),
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            //==================== TUTOR BIO =============================
            Text(
              bio,
              style: const TextStyle(color: Color(0xff888888), fontSize: 16),
            ),

            const SizedBox(height: 16),

            //==================== CLASS DETAILS =========================
            _buildDetailText(subject),
            _buildDetailText('Class $classLevel'),
            _buildDetailText('Group class'),
            _buildDetailText(address),

            const SizedBox(height: 24),

            //==================== PRICE ================================
            Text(
              '\$$price/monthly',
              style: const TextStyle(
                color: Color(0xff2563EB),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 62),

            //==================== CHAT BUTTON (UPDATED) =================
            Obx(() {
              bool isLoading = chatLogic.isChatLoading.value;

              return CustomSuperButton(
                bgGradient: Appgradient.primaryGradient,
                text: isLoading ? "Opening..." : 'Chat with tutor',
                textColor: Colors.white,
                borderColor: Appgradient.primaryGradient.colors[0],

                onTap: isLoading
                    ? () {}
                    : () {
                  if (data?.tutorDetails?.id != null) {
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
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  //==================== DETAIL TEXT BUILDER ===========================
  Widget _buildDetailText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xff2B2B2B),
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}