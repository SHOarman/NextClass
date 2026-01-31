import 'package:flutter/material.dart';
import 'package:get/get.dart';

//======================== Location Controller ========================
import 'package:first_project/core/route/general_controller/location_controller.dart';

//======================== Allow Location Dialog ========================
class AllowLocationDialog extends StatelessWidget {
  const AllowLocationDialog({super.key});

  @override
  Widget build(BuildContext context) {

    //======================== Get or Create Controller ========================
    // If controller already exists, find it
    // Otherwise, create a new one
    final UserLocationController locationController =
    Get.isRegistered<UserLocationController>()
        ? Get.find<UserLocationController>()
        : Get.put(UserLocationController());

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),

      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            const SizedBox(height: 10),

            //======================== Location Icon ========================
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on,
                color: Colors.blue,
                size: 30,
              ),
            ),

            const SizedBox(height: 15),

            //======================== Title Text ========================
            const Text(
              "Access your location",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            //======================== Description Text ========================
            Text(
              "NextClass needs your location to find nearby tutors and connect you with students in your area.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),

            const SizedBox(height: 20),

            //======================== Map Image ========================
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  image: const DecorationImage(
                    image: AssetImage(
                      'assets/backround/map_maker_standard.png',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            //======================== Action Buttons ========================

            // Allow Location Access
            _buildOptionButton(
              label: "Allow Location Access",
              color: Colors.blue,
              textColor: Colors.white,
              onTap: () async {
                Get.back(); // Close dialog
                await locationController.getUserLocation();
              },
            ),

            const SizedBox(height: 10),

            // Don't Allow Location Access
            _buildOptionButton(
              label: "Don't Allow",
              color: const Color(0xFFE3F2FD),
              textColor: Colors.blue,
              onTap: () {
                Get.back(); // Close dialog
              },
            ),
          ],
        ),
      ),
    );
  }

  //======================== Reusable Button Widget ========================
  Widget _buildOptionButton({
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}