import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ======================= CONTROLLER IMPORT =======================
import '../../../Services/Controller_view/tutorprofile.dart';

// ======================= TUTOR PROFILE SCREEN =======================
class TutorProfileScreen extends StatelessWidget {
  const TutorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ======================= CONTROLLER INITIALIZATION =======================
    // Initialize controller using GetX (keeps data in memory)
    Get.put(TutorPublicProfileController());

    return Scaffold(
      backgroundColor: Colors.white,

      // ======================= STATE BUILDER =======================
      // GetBuilder rebuilds UI when controller updates
      body: GetBuilder<TutorPublicProfileController>(
        builder: (ctrl) {
          // ======================= LOADING STATE =======================
          // Show loader if both tutor and booking data are null
          if (ctrl.tutor == null && ctrl.bokking == null) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blue),
            );
          }

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 100),

                // ======================= BACK BUTTON =======================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GestureDetector(
                    onTap: () => Get.back(),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          color: Colors.blue,
                          size: 20,
                        ),
                        Text(
                          "Back",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // ======================= PROFILE IMAGE =======================
                // Network image with error handling
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      ctrl.image, // Common image getter from controller
                      width: 200,
                      height: 180,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        'assets/backround/placeholder.png',
                        width: 200,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ======================= TUTOR INFORMATION =======================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ======================= NAME & RATING =======================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              ctrl.name, // Tutor name getter
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                ctrl.rating.toString(), // Rating getter
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // ======================= BIO SECTION =======================
                      Text(
                        ctrl.bio, // Tutor bio getter
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // ======================= VERIFICATION TITLE =======================
                      const Text(
                        "Verification Status",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // ======================= VERIFICATION STATUS =======================
                      const Row(
                        children: [
                          Icon(Icons.verified, color: Colors.blue),
                          SizedBox(width: 8),
                          Text(
                            "Verified",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}