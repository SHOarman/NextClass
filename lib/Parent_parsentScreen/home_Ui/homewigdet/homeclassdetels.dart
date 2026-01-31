import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Services/Controller_view/teacher_details_controller.dart';
import '../../../Services/Controller_view/chatlogincontoller.dart';

import '../../../core/route/route.dart';

import '../../widget/back_slash/back_slash.dart';
import '../../widget/custom_button/custom_button.dart';

class Homeclassdetels extends StatefulWidget {
  const Homeclassdetels({super.key});

  @override
  State<Homeclassdetels> createState() => _HomeclassdetelsState();
}

class _HomeclassdetelsState extends State<Homeclassdetels> {
  // Inject TeacherDetailsController
  final TeacherDetailsController controller = Get.put(
    TeacherDetailsController(),
  );

  // ✅ Inject Chat Logic Controller
  final chatLogic = Get.put(ChatLogicController());

  // Favorite icon state
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ======================= REACTIVE UI =======================
      body: Obx(() {
        if (controller.classData == null) {
          return const Center(child: CircularProgressIndicator());
        }

        // ======================= DATA EXTRACTION =======================
        final properties = controller.classData!.properties;
        final tutor = properties.tutorDetails;
        final schedules = properties.schedules;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // ======================= TOP BAR =======================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BackSlashButton(onTap: () => Get.back()),
                  IconButton(
                    onPressed: () => setState(() => isFavorite = !isFavorite),
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : const Color(0xff2B2B2B),
                      size: 28,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ======================= TUTOR IMAGE =======================
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    tutor.profilePicture ?? "",
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/backround/placeholder.png',
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ======================= VIEW PROFILE BUTTON =======================
              Center(
                child: OutlinedButton(
                  onPressed: () {
                    Get.toNamed(AppRoute.viewtotureprofile, arguments: tutor);
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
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

              const SizedBox(height: 20),

              // ======================= TUTOR NAME =======================
              Text(
                tutor.fullName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              // ======================= CLASS DESCRIPTION =======================
              Text(
                ("CLASS DESCRIPTION: ${properties.description}"),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 15),

              // ======================= CLASS INFORMATION =======================
              _buildSimpleInfoText("Subject: ${properties.subject}"),
              _buildSimpleInfoText("Level: Class ${properties.level}"),
              _buildSimpleInfoText("Address: ${properties.address}"),

              const SizedBox(height: 20),

              // ======================= CLASS SCHEDULE =======================
              if (schedules.isNotEmpty) ...[
                const Text(
                  "Class Days:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: schedules.map((schedule) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xff2563EB).withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: const Color(0xff2563EB).withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        schedule.dayOfWeek.toString().capitalizeFirst ?? "N/A",
                        style: const TextStyle(
                          color: Color(0xff2563EB),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
              ],

              // ======================= PRICE =======================
              Text(
                "\$${properties.pricePerHour}/monthly",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2563EB),
                ),
              ),

              const SizedBox(height: 40),

              // ======================= REQUEST BOOKING BUTTON =======================
              CustomSuperButton(
                text: 'Request Booking',
                onTap: () {
                  Get.toNamed(
                    AppRoute.requestboking,
                    arguments: controller.classData,
                  );
                },
                bgGradient: const LinearGradient(
                  colors: [Color(0xff2563EB), Color(0xff2563EB)],
                ),
              ),

              const SizedBox(height: 15),

              // ======================= CHAT BUTTON (UPDATED) =======================
              Obx(() {
                bool isLoading = chatLogic.isChatLoading.value;

                return CustomSuperButton(
                  text: isLoading ? "Opening..." : 'Chat with tutor',

                  onTap: isLoading
                      ? () {}
                      : () {
                    chatLogic.initiateChat(
                      receiverId: tutor.id,
                      name: tutor.fullName,
                      profilePicture: tutor.profilePicture ?? "",
                    );
                  },
                  borderColor: const Color(0xff2563EB),
                  textColor: const Color(0xff2563EB),
                );
              }),

              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }

  // ======================= HELPER WIDGET =======================
  Widget _buildSimpleInfoText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
  }
}