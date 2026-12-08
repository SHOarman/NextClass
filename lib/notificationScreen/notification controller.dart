// ignore_for_file: file_names
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../Services/api_Services/api_services.dart';
import 'notification_model.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var unreadCount = 0.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      final response = await http.get(
        Uri.parse("${ApiServices.baseUrl}/api/accounts/notifications/"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List decodedData = jsonDecode(response.body)['results'];
        notifications.assignAll(decodedData.map((e) => NotificationModel.fromJson(e)).toList());

        unreadCount.value = notifications.where((n) => !n.isRead).length;
      }
    } catch (e) {
      debugPrint("Notification Fetch Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAsRead(int id) async {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      notifications[index].isRead = true;
      notifications.refresh();
      unreadCount.value = notifications.where((n) => !n.isRead).length;
    }
  }
}