import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Services/Controller_view/delete_booking_controller.dart';
import '../../Services/Controller_view/chatlogintechercontroller.dart'; // Chat Controller Import
import '../../Services/model_class/bokkingmodelclass.dart';
import '../techerall_widget/customcard/customcard.dart';
import '../techerall_widget/padding_information_model/padding_information_model.dart';

class RejectedValue extends StatelessWidget {
  final List<BookingModel> list;

  const RejectedValue({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    // 1. Delete Controller
    final DeleteBookingController deleteController = Get.put(DeleteBookingController());

    final ChatLogicControllertecher chatLogic = Get.put(ChatLogicControllertecher());

    // Empty state
    if (list.isEmpty) {
      return const Center(
        child: Text(
          "No Rejected Requests Found",
          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final booking = list[index];

          // Extract data safely
          String parentName = booking.parentDetails?.fullName ?? 'Parent Name';
          String classLevel = booking.classDetails?.properties?.level ?? 'N/A';
          String profileImg =
          booking.parentDetails?.profilePicture?.isNotEmpty == true
              ? booking.parentDetails!.profilePicture!
              : 'assets/backround/Rectangle 5050 (5).png';

          final int? parentId = booking.parent ?? booking.parentDetails?.id;

          return Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: CustomCardnew(
              title: parentName,
              subtitle: 'Class $classLevel',
              imagePath: profileImg,
              iconName: 'Rejected by you',
              fullscrenonTap: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (ctx) => AlertDialog(
                    insetPadding: EdgeInsets.symmetric(horizontal: 20),
                    contentPadding: EdgeInsets.zero,
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    content: Obx(() {
                      return Rejecationpaddinginpormationmodel(
                        bookingData: booking,

                        // ✅ Button 1: Chat Logic
                        buttonname1: chatLogic.isChatLoading.value
                            ? 'Opening...'
                            : 'Chat with parent',
                        isLoading: chatLogic.isChatLoading.value, // বাটনে লোডার দেখাবে
                        ontap1: chatLogic.isChatLoading.value
                            ? () {}
                            : () {
                          if (parentId != null) {
                            chatLogic.initiateChat(
                                receiverId: parentId,
                                name: parentName,
                                profilePicture: profileImg
                            );
                          } else {
                            Get.snackbar("Error", "Parent info missing");
                          }
                        },

                        // ✅ Button 2: Delete Logic
                        buttonname2: 'Delete from list',
                        ontap2: () {
                          if (booking.id != null) {
                            deleteController.deleteOrRejectBooking(booking.id!);
                            Get.back(); // ডিলিট হওয়ার পর ডায়ালগ বন্ধ হবে
                          }
                        },
                      );
                    }),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}