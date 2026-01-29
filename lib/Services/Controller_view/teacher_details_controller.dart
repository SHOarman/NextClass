import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Services/model_class/usershow_model.dart';
import '../../../../Services/api_Services/api_services.dart';

class TeacherDetailsController extends GetxController {
  //======================== Reactive State Variables ======================
  // Holds the selected class / teacher details
  final _classData = Rxn<ClassFeature>();

  // Controls loading state during booking request
  final isLoading = false.obs;

  // Stores favorite (like) status for UI
  final isFavorite = false.obs;

  //======================== Getter for UI Access ==========================
  ClassFeature? get classData => _classData.value;

  @override
  void onInit() {
    super.onInit();

    //======================== Load Navigation Arguments ====================
    // Expecting ClassFeature object from previous screen
    if (Get.arguments != null && Get.arguments is ClassFeature) {
      _classData.value = Get.arguments;

      // Debug log for verification
      debugPrint(
        "Tutor Name: ${classData?.properties.tutorDetails.fullName}",
      );
    } else {
      // Handle missing or invalid arguments
      debugPrint("Error: No valid ClassFeature data passed!");
    }
  }

  //======================== Toggle Favorite State =========================
  // Updates favorite icon state in UI
  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }

  //======================== Booking Request Logic =========================
  // Sends booking request for the selected class
  Future<void> requestBooking() async {
    if (classData == null) return;

    try {
      isLoading.value = true;

      // Retrieve saved authentication token
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      // API call to booking endpoint
      final response = await http.post(
        Uri.parse(ApiServices.bookingRequest),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: {
          "class_id": classData!.id,
          "status": "pending",
        },
      );

      // Handle API response
      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          "Success",
          "Booking request sent successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          "Failed to send booking request",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Log booking error
      debugPrint("Booking Error: $e");
    } finally {
      // Stop loader
      isLoading.value = false;
    }
  }
}
