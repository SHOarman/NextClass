import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiServices {
  ApiServices._();

  static const String baseUrl = 'http://10.10.7.51:8000';
//=========================auth===================================
  static const String login = '$baseUrl/api/accounts/auth/login/';
  static const String register = '$baseUrl/api/accounts/auth/register/';
  static const String sendOtp = '$baseUrl/api/accounts/auth/resend_otp/';
  static const String verifyOtp = '$baseUrl/api/accounts/auth/verify_otp/';
  static const String passwordResetRequest =
      '$baseUrl/api/accounts/auth/password_reset_request/';
  static const String passwordResetConfirm =
      '$baseUrl/api/accounts/auth/password_reset_confirm/';

  static const String parentReg = '$baseUrl/api/auth/register/parent/';
  static const String tutorReg = '$baseUrl/api/auth/register/tutor/';
  static const String changepassword =
      '$baseUrl/api/accounts/users/change_password/';

  static const String uploadocument =
      "$baseUrl/api/tutors/profiles/upload_document/";
  static const String updateAcound = "$baseUrl/api/accounts/users/me/";

  static const String createAvailability =
      "$baseUrl/api/tutors/availability/bulk_create/";
  static const String topRated = "$baseUrl/api/tutors/profiles/topRated/";
  static const String featuredtutors = "$baseUrl/api/tutors/profiles/featured/";

  // ===============================Create Class ===================================
  static const String createClass = '$baseUrl/api/classes/';

  // ==============================Bookings==================================
  static const String bookings = "$baseUrl/api/bookings/";
  static const String techerallclasses = "$baseUrl/api/classes/my_listings/";
  static const String classSummary = "$baseUrl/api/classes/summary/";

  //=============================Teachers nearby====================================
  static const String teachersListLocationsWise =
      "$baseUrl/api/tutors/profiles/nearby/";

  //==========================Classes approved by admin=====================================
  static const String parentApprovedClasses =
      "$baseUrl/api/classes/parent-approved-by-admin/";
  static const String listoffclass = "$baseUrl/api/classes/";
  static const String recommendedClasses =
      "/api/accounts/parent-profile/active_classes/";

  //=============================Booking details===================================
  static const String bookingRequest = "$baseUrl/api/bookings/";
  static const String listbokking = "$baseUrl/api/bookings/";
  static const String cencelbokking = "$baseUrl/api/bookings/{id}/cancel/";
  static String confirmBooking(int id) => "/api/bookings/$id/confirm/";

  //=========================================Review=========================================
  static const String reviewAdd = "$baseUrl/api/reviews/";

  //===================================Web Message Socket==========================================
  static String get socketBaseUrl {
    return baseUrl.replaceAll('http', 'ws');
  }

  // =============== Chat Endpoints ==========================
  static const String chatMessages = "$baseUrl/api/chat/messages/";
  static const String conversationsBase = "$baseUrl/api/chat/conversations/";
  static const String startConversation =
      "$baseUrl/api/chat/conversations/start_conversation/";


  static const String favourites="$baseUrl/api/accounts/favourites/";

  //============================================================================
  //============================================================================
  static Future<Map<String, dynamic>?> getChatMessages(
    int conversationId, {
    int page = 1,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final String url =
          "$chatMessages?conversation_id=$conversationId&page=$page&ordering=-created_at";

      debugPrint("🔗 Requesting Chat History: $url");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        debugPrint(
          "❌ Chat Messages API Error: ${response.statusCode} - URL: $url",
        );
        return null;
      }
    } catch (e) {
      debugPrint("❌ Chat Messages Exception: $e");
      return null;
    }
  }

  //============================================================================
  //============================================================================
  static Future<bool> postMarkAsRead(int id) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final String url = "$baseUrl/api/chat/conversations/$id/mark_read/";

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint("Mark As Read Exception: $e");
      return false;
    }
  }

  //============================================================================
  //============================================================================
  static Future<bool> sendChatMessage(
    int conversationId,
    String message,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final response = await http.post(
        Uri.parse(chatMessages),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: json.encode({
          "conversation": conversationId,
          "content": message,
          "message_type": "text",
        }),
      );

      debugPrint("📤 HTTP Send Status: ${response.statusCode}");
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint("❌ HTTP Send Exception: $e");
      return false;
    }
  }

  //============================================================================
  //============================================================================
  static Future<Map<String, dynamic>?> startChatConversation(
    int otherUserId,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final response = await http.post(
        Uri.parse(startConversation),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: json.encode({"other_user_id": otherUserId}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        debugPrint("❌ Start Conversation Failed: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("❌ Start Conversation Exception: $e");
      return null;
    }
  }
}
