import 'dart:convert';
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
  // Show loading while API is working
  final isLoading = false.obs;

  // All bookings from API
  final allBookings = <BookingModel>[].obs;

  // Bookings divided by status
  final acceptedAndPendingBookings = <BookingModel>[].obs;
  final rejectedBookings = <BookingModel>[].obs;
  final completedBookings = <BookingModel>[].obs;

  // -------- Controller life cycle --------
  @override
  void onInit() {
    super.onInit();
    fetchBookings(); // Load data when controller starts
  }

  // -------- Get booking list from API --------
  Future<void> fetchBookings() async {
    try {
      isLoading.value = true;

      // Get saved login token
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      if (token == null) {
        debugPrint('Token not found');
        return;
      }

      // Call booking list API
      final response = await http.get(
        Uri.parse(ApiServices.listbokking),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Convert response to model
        final jsonData = jsonDecode(response.body);
        final bookingResponse = BookingResponseModel.fromJson(jsonData);

        // Save data and filter by status
        allBookings.assignAll(bookingResponse.results ?? []);
        _filterData();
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
        // pending / accepted / approved / confirmed
        acceptedAndPendingBookings.add(booking);
      }
    }

    // Refresh UI
    acceptedAndPendingBookings.refresh();
    completedBookings.refresh();
    rejectedBookings.refresh();
  }

  // -------- Update booking status (Mark as complete) --------
  Future<void> updateBookingStatus(int bookingId, String status) async {
    try {
      isLoading.value = true;

      // Get saved token
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('token');

      // API URL with booking id
      final String url = "${ApiServices.baseUrl}/api/bookings/$bookingId/update_status/";

      // Send PATCH request
      final response = await http.patch(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"status": status}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Reload booking list
        await fetchBookings();

        Get.back(); // Close dialog
        Get.snackbar(
          "Success",
          "Booking marked as $status",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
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
