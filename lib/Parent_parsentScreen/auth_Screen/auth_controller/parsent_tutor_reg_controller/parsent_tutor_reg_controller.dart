import 'dart:convert';
import 'dart:io';

import 'package:first_project/Services/api_Services/api_services.dart';
import 'package:first_project/core/route/route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/route/general_controller/imagepickurecontroller.dart';
import '../../../../core/succesfullcontroler/succesfullcontroler.dart';
import '../../../../teacher_presentScreen/home_ui/home_controller.dart';
import '../../../home_Ui/allow_location/allow_location.dart';

class ParsenttutorRegController extends GetxController {
  //============== ✅ Added for Profile Update ============================
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  //============================= Parent Registration controllers ================================
  final TextEditingController whatSubjectController = TextEditingController();
  final TextEditingController childEducationLevelController =
      TextEditingController();
  final TextEditingController classTypeController = TextEditingController();

  //============================= Tutor Registration controllers ================================
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController educationLevelController =
      TextEditingController();
  final TextEditingController institutionController = TextEditingController();
  // final TextEditingController bioController = TextEditingController();
  final TextEditingController yearsExpController = TextEditingController();
  final TextEditingController teachingPhilosophyController =
      TextEditingController();
  final TextEditingController personalEduLevelController =
      TextEditingController();

  // Checkbox variable
  bool currentlyTeaching = false;

  //============================= Parent Registration Function ================================


  //============================= Parent Registration Function ================================

  Future<void> parentRegistration() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token == null) {
      Get.snackbar("Error", "User not logged in!", backgroundColor: Colors.redAccent);
      return;
    }

    try {
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      // ইউজারের ইনপুট করা সাবজেক্টটি আগে একটি ভেরিয়েবলে নিচ্ছি
      String selectedSubject = whatSubjectController.text;

      Map<String, dynamic> bodyData = {
        "child_education_level": childEducationLevelController.text,
        "class_type": classTypeController.text,
        "preferred_subjects": selectedSubject,
      };

      var response = await http.post(
        Uri.parse(ApiServices.parentReg),
        headers: headers,
        body: jsonEncode(bodyData),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {

        // ✅ নতুন কোড: লোকাল স্টোরেজে সাবজেক্টটি সেভ করা যেন হোম পেজ এটি ব্যবহার করতে পারে
        await prefs.setString('preferred_subjects', selectedSubject);

        childEducationLevelController.clear();
        classTypeController.clear();
        whatSubjectController.clear();

        Get.snackbar(
          "Success",
          "Parent Profile Created Successfully!",
          backgroundColor: Colors.greenAccent,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        // ✅ নতুন কোড: হোম কন্ট্রোলার যদি আগে থেকেই মেমোরিতে থাকে তবে তাকে ডাটা রিলোড করতে বলা
        if (Get.isRegistered<HomeController>()) {
          Get.find<HomeController>().fetchRecommendedClasses();
        }

        Get.toNamed(AppRoute.homedetels);

        Future.delayed(const Duration(milliseconds: 500), () {
          if (Get.context != null) {
            Get.dialog(AllowLocationDialog(), barrierDismissible: false);
          }
        });
      } else {
        // আগের মত এরর হ্যান্ডেলিং...
      }
    } catch (error) {
      Get.snackbar("Error", "Check Internet Connection", backgroundColor: Colors.redAccent);
    }
  }

  //============================= Tutor Registration Function ================================

  Future<void> registerTutor(BuildContext context) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token == null) {
      Get.snackbar(
        "Error",
        "User not logged in!",
        backgroundColor: Colors.redAccent,
      );
      return;
    }

    final ImagePickureController imageController =
        Get.find<ImagePickureController>();

    if (imageController.selectedImagePath.value.isEmpty) {
      Get.snackbar(
        "Required",
        "Please upload your certification image",
        backgroundColor: Colors.redAccent,
      );
      return;
    }

    if (fromDateController.text.isEmpty || toDateController.text.isEmpty) {
      Get.snackbar(
        "Required",
        "Please select Start and End Date",
        backgroundColor: Colors.redAccent,
      );
      return;
    }

    try {
      var headers = {'Authorization': 'Bearer $token'};
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiServices.tutorReg),
      );
      request.headers.addAll(headers);

      request.fields['from_date'] = fromDateController.text;
      request.fields['to_date'] = toDateController.text;
      request.fields['currently_teaching'] = currentlyTeaching.toString();
      request.fields['personal_education_level'] =
          personalEduLevelController.text;

      debugPrint(
        "=== Sending Registration Data ===\nFields: ${request.fields}",
      );

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 || response.statusCode == 201) {
        // print("Registration Successful. Starting Document Upload...");
        await uploadDocument(token);

        if (!context.mounted) return;
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: Colors.white,
            content: Reviewpopupmsg(
              name: 'Successful',
              namedetels:
                  'Your account is under review. You\'ll be notified when your account is approved.',
              buName1: 'Close',
              ontap1: () {
                Get.toNamed(AppRoute.home2);
              },
            ),
          ),
        );

        fromDateController.clear();
        toDateController.clear();
        personalEduLevelController.clear();
        imageController.clearImage();
      } else {
        Get.snackbar(
          "Error",
          "Registration Failed: ${response.body}",
          backgroundColor: Colors.redAccent,
        );
      }
    } catch (e) {
      // print("Error: $e");
      Get.snackbar(
        "Error",
        "Something went wrong",
        backgroundColor: Colors.redAccent,
      );
    }
  }

  //================uploadDocumentprofile=========================================

  Future<void> uploadDocument(String token) async {
    final ImagePickureController docController =
        Get.find<ImagePickureController>();

    if (docController.selectedFile.value == null) {
      Get.snackbar("Error", "Please select a document");
      return;
    }

    File file = docController.selectedFile.value!;

    try {
      // print("⏳ Uploading: ${file.path.split('/').last}...");

      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiServices.uploadocument),
      );
      request.headers.addAll({'Authorization': 'Bearer $token'});
      request.fields['document_type'] = 'nid';

      var multipartFile = await http.MultipartFile.fromPath('file', file.path);
      request.files.add(multipartFile);

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          "Success",
          "Document Uploaded Successfully!",
          backgroundColor: Colors.green,
        );
      } else {
        // print("❌ Upload Failed: ${response.statusCode}");
      }
    } catch (e) {
      // print("❌ Error: $e");
    }
  }

  //================ ✅✅✅ NEW: Update Profile Function ✅✅✅ =================

  Future<void> updateProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token == null) {
      Get.snackbar(
        "Error",
        "User not logged in!",
        backgroundColor: Colors.redAccent,
      );
      return;
    }

    try {
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      // Create Body
      Map<String, dynamic> body = {};

      if (fullNameController.text.isNotEmpty) {
        body["full_name"] = fullNameController.text;
      }
      if (bioController.text.isNotEmpty) {
        body["bio"] = bioController.text;
      }

      // print("=== Updating Profile Body ===\n$body");

      var response = await http.patch(
        Uri.parse(ApiServices.updateAcound),
        headers: headers,
        body: jsonEncode(body),
      );

      // print("Status: ${response.statusCode}");
      // print("Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.back(); // Close Edit Page
        Get.snackbar(
          "Success",
          "Profile Updated Successfully!",
          backgroundColor: Colors.greenAccent,
          colorText: Colors.black,
        );
      } else {
        Get.snackbar(
          "Error",
          "Update Failed: ${response.body}",
          backgroundColor: Colors.redAccent,
        );
      }
    } catch (e) {
      // print("Error: $e");
      Get.snackbar(
        "Error",
        "Check Internet Connection",
        backgroundColor: Colors.redAccent,
      );
    }
  }
}
