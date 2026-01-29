import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../model_class/usershow_model.dart';
import '../api_Services/api_services.dart';

class ExpandedPageController extends GetxController {
  //====================== Loading State ======================
  // Controls loader visibility during API call
  var isLoading = false.obs;

  //====================== Data Lists =========================
  // Stores original API data (backup list)
  var allStaticClasses = <ClassFeature>[].obs;

  // Stores filtered data shown in UI
  var activeClasses = <ClassFeature>[].obs;

  @override
  void onInit() {
    super.onInit();

    //====================== Initial API Call ==================
    fetchAllActiveClasses();
  }

  //====================== Fetch Active Classes (API) =========
  // Fetches class list from server and filters active/approved ones
  Future<void> fetchAllActiveClasses() async {
    try {
      isLoading.value = true;

      // Get saved authentication token
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      // API request (old endpoint)
      final response = await http.get(
        Uri.parse("${ApiServices.baseUrl}/api/classes/"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      debugPrint("📡 API Status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = jsonDecode(response.body);

        // Parse response using model
        final modelResponse = ClassFeatureResponse.fromJson(decodedData);

        // Filter only approved or active classes
        var approvedList = modelResponse.results.where((item) {
          final String status =
          (item.properties.status ?? "").toLowerCase();
          return status == 'approved' || status == 'active';
        }).toList();

        // Assign data to observable lists
        allStaticClasses.assignAll(approvedList);
        activeClasses.assignAll(approvedList);

        debugPrint(
          "✅ Data loaded successfully. Total active classes: ${activeClasses.length}",
        );
      }
    } catch (e) {
      // Handle API or parsing error
      debugPrint("❌ API Error: $e");
    } finally {
      // Stop loader
      isLoading.value = false;
    }
  }

  //====================== Search & Filter ====================
  // Filters class list by subject, tutor name, or title
  void filterBySubject(String query) {
    if (query.isEmpty) {
      // Reset to full list when search is empty
      activeClasses.assignAll(allStaticClasses);
    } else {
      final searchText = query.toLowerCase();

      final filteredList = allStaticClasses.where((item) {
        final subject =
        (item.properties.subject ?? "").toLowerCase();
        final tutorName =
        (item.properties.tutorDetails.fullName ?? "").toLowerCase();
        final title =
        (item.properties.title ?? "").toLowerCase();

        return subject.contains(searchText) ||
            tutorName.contains(searchText) ||
            title.contains(searchText);
      }).toList();

      activeClasses.assignAll(filteredList);
    }
  }
}
