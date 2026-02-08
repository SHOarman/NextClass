// // // // import 'dart:convert';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:get/get.dart';
// // // // import 'package:http/http.dart' as http;
// // // // import 'package:shared_preferences/shared_preferences.dart';
// // // //
// // // // import '../api_Services/api_Services.dart';
// // // // import '../model_class/favorite_model.dart';
// // // //
// // // // class FavoriteController extends GetxController {
// // // //   var isLoading = false.obs;
// // // //   var favoriteClasses = <FavoriteItem>[].obs;
// // // //
// // // //   // 🔹 Prevent multiple API call
// // // //   var isToggling = false.obs;
// // // //
// // // //   @override
// // // //   void onInit() {
// // // //     super.onInit();
// // // //     fetchFavorites();
// // // //   }
// // // //
// // // //   // ================= GET: Favorite List =================
// // // //   Future<void> fetchFavorites() async {
// // // //     try {
// // // //       isLoading(true);
// // // //
// // // //       final prefs = await SharedPreferences.getInstance();
// // // //       final token = prefs.getString('token');
// // // //       if (token == null) return;
// // // //
// // // //       final response = await http.get(
// // // //         Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/"),
// // // //         headers: {
// // // //           'Authorization': 'Bearer $token',
// // // //         },
// // // //       );
// // // //
// // // //       if (response.statusCode == 200) {
// // // //         final decoded = jsonDecode(response.body);
// // // //         final model = FavoriteResponseModel.fromJson(decoded);
// // // //         favoriteClasses.assignAll(model.results ?? []);
// // // //       }
// // // //     } catch (e) {
// // // //       debugPrint("❌ GET Error: $e");
// // // //     } finally {
// // // //       isLoading(false);
// // // //     }
// // // //   }
// // // //
// // // //   // ================= POST: Toggle Favourite =================
// // // //   Future<void> toggleFavourite(int tutorId) async {
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //     final token = prefs.getString('token');
// // // //     if (token == null) return;
// // // //
// // // //     try {
// // // //       final response = await http.post(
// // // //         Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/toggle/"),
// // // //         headers: {
// // // //           'Authorization': 'Bearer $token',
// // // //           'Content-Type': 'application/json',
// // // //         },
// // // //         body: jsonEncode({'tutor_id': tutorId}), // MUST be tutor ID
// // // //       );
// // // //
// // // //       debugPrint("📡 STATUS: ${response.statusCode}");
// // // //       debugPrint("📡 BODY: ${response.body}");
// // // //
// // // //       if (response.statusCode == 200 || response.statusCode == 201) {
// // // //         await fetchFavorites();
// // // //       } else {
// // // //         Get.snackbar(
// // // //           "Error",
// // // //           "Failed (${response.statusCode})",
// // // //           backgroundColor: Colors.red,
// // // //           colorText: Colors.white,
// // // //         );
// // // //       }
// // // //     } catch (e) {
// // // //       debugPrint("❌ POST Error: $e");
// // // //     }
// // // //   }}
// // //
// // //
// // // import 'dart:convert';
// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'package:shared_preferences/shared_preferences.dart';
// // //
// // // import '../api_Services/api_services.dart';
// // // import '../model_class/recommend.dart';
// // // import '../model_class/usershow_model.dart';
// // //
// // // class FavoriteController extends GetxController {
// // //   var isLoading = false.obs;
// // //   var favoriteClasses = <ClassFeature>[].obs;
// // //
// // //   bool isFavorite(int? id) {
// // //     return favoriteClasses.any((element) => element.id == id);
// // //   }
// // //
// // //   // প্যারামিটার টাইপ ClassFeature করে দিন
// // //   Future<void> toggleFavourite(ClassFeature item) async {
// // //     final tutorId = item.id;
// // //     if (tutorId == null) return;
// // //
// // //     final prefs = await SharedPreferences.getInstance();
// // //     final token = prefs.getString('token');
// // //
// // //     // Optimistic Update
// // //     if (isFavorite(tutorId)) {
// // //       favoriteClasses.removeWhere((e) => e.id == tutorId);
// // //     } else {
// // //       favoriteClasses.add(item);
// // //     }
// // //
// // //     try {
// // //       final response = await http.post(
// // //         Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/toggle/"),
// // //         headers: {
// // //           'Authorization': 'Bearer $token',
// // //           'Content-Type': 'application/json',
// // //         },
// // //         body: jsonEncode({'tutor_id': tutorId}),
// // //       );
// // //
// // //       if (response.statusCode == 200 || response.statusCode == 201) {
// // //         await fetchFavorites();
// // //       } else {
// // //         await fetchFavorites(); // Rollback on error
// // //       }
// // //     } catch (e) {
// // //       await fetchFavorites();
// // //     }
// // //   }
// // //
// // //   Future<void> fetchFavorites() async {
// // //     try {
// // //       isLoading(true);
// // //       final prefs = await SharedPreferences.getInstance();
// // //       final token = prefs.getString('token');
// // //       if (token == null) return;
// // //
// // //       final response = await http.get(
// // //         Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/"),
// // //         headers: {
// // //           'Authorization': 'Bearer $token',
// // //           'Content-Type': 'application/json',
// // //         },
// // //       );
// // //
// // //       if (response.statusCode == 200) {
// // //         final decoded = jsonDecode(response.body);
// // //
// // //         // ফেভারিট এপিআই সাধারণত সরাসরি 'results' এর ভেতর লিস্ট দেয়
// // //         // তাই আমরা সরাসরি results থেকে ম্যাপ করব
// // //         final List? rawData = decoded['results'];
// // //
// // //         if (rawData != null) {
// // //           List<ClassFeature> loadedFavorites = [];
// // //
// // //           for (var item in rawData) {
// // //             try {
// // //               // প্রতিটি আইটেমকে আলাদাভাবে ট্রাই-ক্যাচ করা হচ্ছে যাতে একটি নষ্ট ডাটার জন্য পুরো লিস্ট ফেইল না করে
// // //               loadedFavorites.add(
// // //                   ClassFeature.fromJson(item as Map<String, dynamic>));
// // //             } catch (e) {
// // //               debugPrint("⚠️ Skipping one item due to parsing error: $e");
// // //             }
// // //           }
// // //           favoriteClasses.assignAll(loadedFavorites);
// // //         }
// // //       }
// // //     } catch (e) {
// // //       debugPrint("❌ GET Error: $e");
// // //     } finally {
// // //       isLoading(false);
// // //     }
// // //   }}
// //
// //
// //
// // import 'dart:convert';
// //
// // import 'package:flutter/cupertino.dart';
// // import 'package:get/get_rx/src/rx_types/rx_types.dart';
// // import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // import '../api_Services/api_Services.dart';
// // import '../model_class/usershow_model.dart';
// //
// // class FavoriteController extends GetxController {
// //   var isLoading = false.obs;
// //   var favoriteClasses = <ClassFeature>[].obs; // ClassFeature ব্যবহার করুন
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     fetchFavorites();
// //   }
// //
// //   bool isFavorite(int? id) {
// //     if (id == null) return false;
// //     return favoriteClasses.any((element) => element.id == id);
// //   }
// //
// //   Future<void> fetchFavorites() async {
// //     try {
// //       isLoading(true);
// //       final prefs = await SharedPreferences.getInstance();
// //       final token = prefs.getString('token');
// //       if (token == null) return;
// //
// //       final response = await http.get(
// //         Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/"),
// //         headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'},
// //       );
// //
// //       if (response.statusCode == 200) {
// //         final decoded = jsonDecode(response.body);
// //         final List? rawData = decoded['results'];
// //         if (rawData != null) {
// //           // ClassFeature.fromJson ব্যবহার করে ম্যাপ করুন
// //           favoriteClasses.assignAll(
// //               rawData.map((e) => ClassFeature.fromJson(e)).toList()
// //           );
// //         }
// //       }
// //     } catch (e) {
// //       debugPrint("❌ GET Error: $e");
// //     } finally {
// //       isLoading(false);
// //     }
// //   }
// //
// //   Future<void> toggleFavourite(ClassFeature item) async {
// //     final tutorId = item.id;
// //     if (tutorId == null) return;
// //
// //     // Optimistic UI Update: সাথে সাথে UI চেঞ্জ হবে
// //     if (isFavorite(tutorId)) {
// //       favoriteClasses.removeWhere((e) => e.id == tutorId);
// //     } else {
// //       favoriteClasses.add(item);
// //     }
// //     favoriteClasses.refresh(); // রিফ্রেশ নিশ্চিত করুন
// //
// //     try {
// //       final prefs = await SharedPreferences.getInstance();
// //       final token = prefs.getString('token');
// //       final response = await http.post(
// //         Uri.parse("${ApiServices.baseUrl}/api/accounts/favourites/toggle/"),
// //         headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'},
// //         body: jsonEncode({'tutor_id': tutorId}),
// //       );
// //       if (response.statusCode != 200 && response.statusCode != 201) {
// //         fetchFavorites(); // সার্ভারে এরর হলে লিস্ট রোলব্যাক করবে
// //       }
// //     } catch (e) {
// //       fetchFavorites();
// //     }
// //   }
// // }
//
//
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import '../model_class/usershow_model.dart';
//
// class FavoriteController extends GetxController {
//   final storage = GetStorage();
//   var favoriteClasses = <ClassFeature>[].obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadFromStorage(); // অ্যাপ ওপেন হলে আগের সেভ করা ডাটা লোড হবে
//   }
//
//   // আইডি চেক করার হেল্পার
//   bool isFavorite(int? id) {
//     if (id == null) return false;
//     return favoriteClasses.any((element) => element.id == id);
//   }
//
//   // ফেভারিট টগল করার মেইন ফাংশন
//   void toggleFavourite(ClassFeature item) {
//     if (isFavorite(item.id)) {
//       // যদি আগে থেকেই থাকে তবে রিমুভ হবে
//       favoriteClasses.removeWhere((e) => e.id == item.id);
//
//       // রিমুভ মেসেজ (Snackbar)
//       Get.snackbar(
//         "Removed",
//         "Removed from favorites",
//         snackPosition: SnackPosition.BOTTOM,
//         duration: const Duration(milliseconds: 800),
//       );
//     } else {
//       // যদি না থাকে তবে অ্যাড হবে
//       favoriteClasses.add(item);
//
//       // অ্যাড মেসেজ (Snackbar)
//       Get.snackbar(
//         "Added",
//         "Added to favorites",
//         snackPosition: SnackPosition.BOTTOM,
//         duration: const Duration(milliseconds: 800),
//       );
//     }
//
//     saveToStorage();
//
//     favoriteClasses.refresh();
//   }
//
//   // ডাটা GetStorage-এ রাইট করা
//   void saveToStorage() {
//     List data = favoriteClasses.map((item) => item.toJson()).toList();
//     storage.write('my_favorites', data);
//   }
//
//   void loadFromStorage() {
//     List? storedData = storage.read<List>('my_favorites');
//     if (storedData != null) {
//       favoriteClasses.assignAll(
//           storedData.map((e) => ClassFeature.fromJson(e as Map<String, dynamic>)).toList()
//       );
//     }
//   }
// }

import 'package:flutter/foundation.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';

import '../model_class/usershow_model.dart';

class FavoriteController extends GetxController {
  final storage = GetStorage();
  var favoriteClasses = <ClassFeature>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFromStorage();
  }

  bool isFavorite(int? id) {
    if (id == null) return false;
    return favoriteClasses.any((element) => element.id == id);
  }

  void toggleFavourite(ClassFeature item) {
    if (isFavorite(item.id)) {
      favoriteClasses.removeWhere((e) => e.id == item.id);
      Get.snackbar(
        "Removed",
        "Removed from favorites",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      favoriteClasses.add(item);
      Get.snackbar(
        "Added",
        "Added to favorites",
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    saveToStorage();
    favoriteClasses.refresh();
  }

  void saveToStorage() {
    List data = favoriteClasses.map((item) => item.toJson()).toList();
    storage.write('my_favorites', data);
  }

  void loadFromStorage() {
    var storedData = storage.read('my_favorites');

    if (storedData != null && storedData is List) {
      try {
        favoriteClasses.assignAll(
          storedData
              .map((e) => ClassFeature.fromJson(Map<String, dynamic>.from(e)))
              .toList(),
        );
      } catch (e) {
        debugPrint("❌ Error loading favorites: $e");
      }
    }
  }
}
