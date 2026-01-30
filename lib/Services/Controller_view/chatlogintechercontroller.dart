
import 'package:flutter/cupertino.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../core/route/route.dart';
import '../api_Services/api_Services.dart';

class ChatLogicControllertecher extends GetxController {
  // লোডিং স্টেট (যাতে যে কোনো বাটন লোডিং দেখাতে পারে)
  var isChatLoading = false.obs;
  // কোন ইউজার আইডির জন্য লোডিং হচ্ছে তা ট্র্যাক করতে (অপশনাল)
  var loadingUserId = (-1).obs;

  // -------- Reusable Chat Function --------
  // আমরা এখানে সরাসরি data পাস করব, কোনো নির্দিষ্ট মডেল নয়
  Future<void> initiateChat({
    required int receiverId,
    required String name,
    required String profilePicture
  }) async {

    try {
      isChatLoading.value = true;
      loadingUserId.value = receiverId; // নির্দিষ্ট বাটনে লোডিং দেখানোর জন্য

      // API কল
      final response = await ApiServices.startChatConversation(receiverId);

      if (response != null && response['id'] != null) {
        final int conversationId = response['id'];

        debugPrint("Chat started. Conversation ID: $conversationId");

        // চ্যাট স্ক্রিনে নেভিগেট করা
        Get.toNamed(
          AppRoute.chat2,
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