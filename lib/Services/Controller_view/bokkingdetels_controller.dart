import 'package:get/get.dart';
import '../model_class/bokkingmodelclass.dart';

// ================= Booking Details Controller =================
class BookingDetailsController extends GetxController {
  // -------- Booking information --------
  late BookingModel bookingData; // Booking data received from previous screen

  // Show loading while chat is starting
  var isChatLoading = false.obs;

  // -------- Controller life cycle --------
  @override
  void onInit() {
    super.onInit();

    // Get booking data from navigation argument
    if (Get.arguments != null && Get.arguments is BookingModel) {
      bookingData = Get.arguments;
    }
  }

  // -------- Start chat with tutor --------
  // Future<void> startChatWithTutor() async {
  //
  //   // Check tutor id before starting chat
  //   if (bookingData.tutorDetails?.id == null) {
  //     Get.snackbar(
  //       "Error",
  //       "Tutor ID not found",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.redAccent,
  //       colorText: Colors.white,
  //     );
  //     return;
  //   }
  //
  //   try {
  //     isChatLoading.value = true;
  //
  //     // Get tutor user id
  //     final int tutorUserId = bookingData.tutorDetails!.id!;
  //
  //     // Call API to create or get conversation
  //     final response = await ApiServices.startChatConversation(tutorUserId);
  //
  //     // If API returns conversation id
  //     if (response != null && response['id'] != null) {
  //       final int conversationId = response['id'];
  //       final String tutorName = bookingData.tutorDetails?.fullName ?? "Tutor";
  //       final String tutorProfile = bookingData.tutorDetails?.profilePicture ?? "";
  //
  //       debugPrint("Chat started. Conversation ID: $conversationId");
  //
  //       // Navigate to chat screen with required data
  //       Get.toNamed(
  //         AppRoute.chatScreen1,
  //         arguments: {
  //           'id': conversationId,   // Conversation id
  //           'name': tutorName,      // Tutor name
  //           'profile': tutorProfile,// Tutor profile image
  //           'receiverId': tutorUserId, // Used for message sending
  //         },
  //       );
  //     } else {
  //       // API failed to create conversation
  //       Get.snackbar(
  //         "Error",
  //         "Could not start chat. Please try again",
  //       );
  //     }
  //   } catch (e) {
  //     debugPrint("Chat error: $e");
  //
  //     // Server or network error
  //     Get.snackbar(
  //       "Error",
  //       "Server not responding. Try later",
  //     );
  //   } finally {
  //     isChatLoading.value = false;
  //   }
  // }
}
