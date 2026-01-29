import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../Services/model_class/bokkingmodelclass.dart';
import '../create_newclasses/class_provider.dart';
import '../../Services/api_Services/api_services.dart';

class HomeController extends GetxController {
  // --------------------------
  // Controllers & Providers
  // --------------------------
  final TextEditingController searchController = TextEditingController();
  final ClassProvider provider = ClassProvider();

  // --------------------------
  // State variables
  // --------------------------
  var allBookingData = BookingResponseModel().obs;
  var classList = [].obs;             // টিউটরের নিজের ক্লাস
  var recommendedClasses = [].obs;    // রিকমেন্ডেড ক্লাস লিস্ট
  var searchResults = [].obs;         // ✅ নতুন: সার্চ রেজাল্ট লিস্ট

  var pendingRequestCount = 0.obs;
  var isLoading = false.obs;          // জেনারেল লোডিং
  var isRecLoading = false.obs;       // রিকমেন্ডেশন লোডিং
  var isSearching = false.obs;        // ✅ নতুন: সার্চ লোডিং ইন্ডিকেটর

  var userSelectedSubject = "".obs;   // ইউজারের পছন্দের বিষয়

  // --------------------------
  // Lifecycle: onInit
  // --------------------------
  @override
  void onInit() {
    super.onInit();
    fetchActiveClasses();
    fetchPendingRequests();
    fetchRecommendedClasses();
  }

  // ==============================
  // ✅ NEW: SEARCH TUTORS FUNCTION
  // ==============================
  void searchTutors(String query) async {
    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    try {
      isSearching.value = true;
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      // সার্চ API URL (Query Parameter সহ)
      String url = "${ApiServices.baseUrl}/api/accounts/parent-profile/active_classes/?search=$query";

      var response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        // GeoJSON ফরম্যাট অনুযায়ী ডাটা results -> features এ থাকে
        searchResults.value = data['results']['features'] ?? [];
      }
    } catch (e) {
      debugPrint("Error during search: $e");
    } finally {
      isSearching.value = false;
    }
  }

  // ==============================
  // FETCH RECOMMENDED CLASSES
  // ==============================
  void fetchRecommendedClasses() async {
    try {
      isRecLoading.value = true;
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      // SharedPreferences থেকে পছন্দের বিষয় নেওয়া
      String preferredSubject = prefs.getString('preferred_subjects') ?? "English";
      userSelectedSubject.value = preferredSubject;

      String url = "${ApiServices.baseUrl}/api/accounts/parent-profile/active_classes/?preferred_subjects=$preferredSubject";

      var response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        recommendedClasses.value = data['results']['features'] ?? [];
      }
    } catch (e) {
      debugPrint("Error fetching recommended classes: $e");
    } finally {
      isRecLoading.value = false;
    }
  }

  // ====================
  // FETCH ACTIVE CLASSES
  // ====================
  void fetchActiveClasses() async {
    isLoading.value = true;
    try {
      final response = await provider.getMyClasses();
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = response.body;
        if (responseData.containsKey('results')) {
          classList.value = responseData['results'];
        }
      }
    } catch (e) {
      debugPrint("Error fetching active classes: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ====================
  // FETCH PENDING BOOKINGS
  // ====================
  void fetchPendingRequests() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? currentTutorId = prefs.getInt('user_id');
      final response = await provider.getAllBookings();

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = response.body;
        final List allBookings = responseData['results'] ?? [];

        final myPendingList = allBookings.where((booking) {
          return booking['status'].toString().toLowerCase() == "pending" &&
              booking['tutor'] == currentTutorId;
        }).toList();

        pendingRequestCount.value = myPendingList.length;
      }
    } catch (e) {
      debugPrint("Error filtering pending requests: $e");
    }
  }

  // ====================
  // REFRESH ALL DATA
  // ====================
  Future<void> refreshAllData() async {
    try {
      await Future.wait([
        Future.microtask(() => fetchActiveClasses()),
        Future.microtask(() => fetchPendingRequests()),
        Future.microtask(() => fetchRecommendedClasses()),
      ]);
    } catch (e) {
      debugPrint("Refresh Error: $e");
    }
  }
}