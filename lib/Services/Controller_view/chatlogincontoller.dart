import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api_Services/api_Services.dart';
import '../../core/route/route.dart';

class ChatLogicController extends GetxController {
  var isChatLoading = false.obs;
  var loadingUserId = (-1).obs;

  // -------- Reusable Chat Function --------
  Future<void> initiateChat({
    required int receiverId,
    required String name,
    required String profilePicture
  }) async {

    try {
      isChatLoading.value = true;
      loadingUserId.value = receiverId;

      final response = await ApiServices.startChatConversation(receiverId);

      if (response != null && response['id'] != null) {
        final int conversationId = response['id'];

        debugPrint("Chat started. Conversation ID: $conversationId");

        Get.toNamed(
          AppRoute.chatScreen1,
          arguments: {
            'id': conversationId,
            'name': name,
            'profile': profilePicture,
            'receiverId': receiverId,
          },
        );
      } else {
        Get.snackbar("Error", "Could not start chat.");
      }
    } catch (e) {
      debugPrint("Chat error: $e");
      Get.snackbar("Error", "Server error occurred.");
    } finally {
      isChatLoading.value = false;
      loadingUserId.value = -1;
    }
  }
}








