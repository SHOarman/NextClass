import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Services/model_class/usershow_model.dart';
import '../../../../Services/api_Services/api_services.dart';

class TeacherDetailsController extends GetxController {
  final _classData = Rxn<ClassFeature>();
  final heroTag = "".obs; // Reactive hero tag
  final isLoading = false.obs;
  final isFavorite = false.obs;

  ClassFeature? get classData => _classData.value;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      if (Get.arguments is ClassFeature) {
        _classData.value = Get.arguments;
        heroTag.value = "tutor_${_classData.value?.id}";
      } else if (Get.arguments is Map) {
        _classData.value = Get.arguments['data'];
        heroTag.value = Get.arguments['heroTag'] ?? "tutor_${_classData.value?.id}";
      }
    }
  }

  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }

  Future<void> requestBooking() async {
    if (classData == null) return;
    try {
      isLoading.value = true;
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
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

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Booking request sent successfully!", backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar("Error", "Failed to send booking request", backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      debugPrint("Booking Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
