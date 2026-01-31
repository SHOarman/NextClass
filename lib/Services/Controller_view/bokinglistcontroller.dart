import 'dart:convert';
import 'package:first_project/teacher_presentScreen/home_ui/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// ================= API & Models =================
import '../../../../Services/api_Services/api_services.dart';
import '../model_class/bokkingmodelclass.dart';

// ================= Booking List Controller =================
class BookingListController extends GetxController {
  // -------- State variables --------
  final isLoading = false.obs;

  // All bookings from API
  final allBookings = <BookingModel>[].obs;

  // Bookings divided by status
  final acceptedAndPendingBookings = <BookingModel>[].obs;
  final rejectedBookings = <BookingModel>[].obs;
  final completedBookings = <BookingModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchBookings(); 
  }

  // -------- Get booking list from API --------
  Future<void> fetchBookings() async {
    try {
      isLoading.value = true;

      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      if (token == null) {
        debugPrint('Token not found');
        return;
      }

      final response = await http.get(
        Uri.parse(ApiServices.listbokking),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final bookingResponse = BookingResponseModel.fromJson(jsonData);

        allBookings.assignAll(bookingResponse.results ?? []);
        _filterData();

        _updateHomeStats();
      } else {
        debugPrint('API Error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Fetch Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // -------- Filter bookings by status --------
  void _filterData() {
    acceptedAndPendingBookings.clear();
    completedBookings.clear();
    rejectedBookings.clear();

    for (final booking in allBookings) {
      final String status = (booking.status ?? '').toLowerCase().trim();

      if (status == 'completed' || status == 'finish') {
        completedBookings.add(booking);
      } else if (status == 'rejected' || status == 'cancelled') {
        rejectedBookings.add(booking);
      } else {
        acceptedAndPendingBookings.add(booking);
      }
    }

    acceptedAndPendingBookings.refresh();
    completedBookings.refresh();
    rejectedBookings.refresh();
  }

  // -------- Update booking status (Mark as complete/Accept/Reject) --------
  Future<void> updateBookingStatus(int bookingId, String status) async {
    try {
      isLoading.value = true;

      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      final String url =
          "${ApiServices.baseUrl}/api/bookings/$bookingId/update_status/";

      final response = await http.patch(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"status": status}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchBookings();

        if (Get.isOverlaysOpen) Get.back(); 

        Get.snackbar(
          "Success",
          "Booking status updated to $status",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
      } else {
        Get.snackbar("Error", "Status update failed");
      }
    } catch (e) {
      debugPrint('Update Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void _updateHomeStats() {
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().refreshAllData();
      debugPrint("🔔 Home stats requested to refresh from BookingController");
    }
  }

  // -------- Get color based on booking status --------
  Color getStatusColor(String? status) {
    final s = (status ?? '').toLowerCase().trim();
    switch (s) {
      case 'pending':
        return Colors.amber;
      case 'accepted':
      case 'approved':
      case 'confirmed':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'rejected':
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
