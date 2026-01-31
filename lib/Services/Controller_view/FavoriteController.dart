import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../api_Services/api_Services.dart';
import '../model_class/favoritemodel class.dart';

class FavoriteController extends GetxController {
  var isLoading = false.obs;
  var favoriteClasses = <FavoriteItem>[].obs;

  @override
  void onInit() {
    fetchFavorites();
    super.onInit();
  }

  // ================= GET Method: ফেভারিট লিস্ট লোড করা =================
  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) return;

      // {{baseURL}}/api/accounts/favourites/ -> GET Method
      final response = await http.get(
        Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = jsonDecode(response.body);
        final modelResponse = FavoriteResponseModel.fromJson(decodedData);
        favoriteClasses.assignAll(modelResponse.results ?? []);
      }
    } catch (e) {
      debugPrint("❌ GET Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ================= POST Method: ফেভারিট টগল করা =================
  Future<void> toggleFavourite(int classId, int index) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token == null) return;

    final bool isExist = favoriteClasses.any((item) => item.id == classId);
    if (isExist) {
      favoriteClasses.removeWhere((item) => item.id == classId);
    }
    favoriteClasses.refresh();

    try {
      // {{baseURL}}/api/accounts/favourites/toggle/ -> POST Method
      final response = await http.post(
        Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/toggle/"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json'
        },
        body: jsonEncode({'class_id': classId}),
      );

      debugPrint("📡 POST Status: ${response.statusCode}");
      debugPrint("📡 POST Body: ${response.body}");

      // এপিআই সফল হলে (২০০ বা ২০১)
      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchFavorites(); // সার্ভারের সাথে সিঙ্ক করা
      } else {
        // এপিআই ফেইল করলে আগের অবস্থায় ফিরে যাওয়া
        await fetchFavorites();
        Get.snackbar(
            "Error",
            "Server returned ${response.statusCode}",
            backgroundColor: Colors.red,
            colorText: Colors.white
        );
      }
    } catch (e) {
      await fetchFavorites();
      debugPrint("❌ POST Error: $e");
    }
  }
}