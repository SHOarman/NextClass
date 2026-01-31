import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../Services/Controller_view/cancel_booking_controller.dart';
import '../../../../../../core/route/route.dart';
import '../../../../../../unity/app_colors/app_gradient.dart';
import '../../../../../widget/custom_button/custom_button.dart';
import '../../../../../widget/custom_textfield/custom_textfield.dart';

class CancelModel extends StatefulWidget {
  const CancelModel({super.key});

  @override
  State<CancelModel> createState() => _CancelModelState();
}

class _CancelModelState extends State<CancelModel> {
  bool isYesselected = false;
  bool isNoselected = false;

  final CancelBookingController cancelBookingController = Get.put(
    CancelBookingController(),
  );

  @override
  Widget build(BuildContext context) {
    // Navigation Argument Handling
    final dynamic args = Get.arguments;
    int? bookingId;

    if (args is int) {
      bookingId = args;
    } else if (args != null) {
      try {
        bookingId = args.id;
      } catch (e) {
        debugPrint("Error extracting ID: $e");
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Are you sure?',
                style: TextStyle(
                  color: Color(0xff2B2B2B),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Once you cancel, you won’t be able to join this class.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xff888888),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 24),

              // Selection Toggle Buttons
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isYesselected = true;
                          isNoselected = false;
                        });
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: isYesselected
                              ? const Color(0xff2563EB)
                              : const Color(0xffDBDBDB),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            'Yes',
                            style: TextStyle(
                              color: isYesselected
                                  ? Colors.white
                                  : const Color(0xff2B2B2B),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isNoselected = true;
                          isYesselected = false;
                        });
                        Get.offAllNamed(AppRoute.homedetels);
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: isNoselected
                              ? const Color(0xff2563EB)
                              : const Color(0xffDBDBDB),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            'No',
                            style: TextStyle(
                              color: isNoselected
                                  ? Colors.white
                                  : const Color(0xff2B2B2B),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'What is your reason for cancelling?',
                  style: TextStyle(
                    color: Color(0xff2B2B2B),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Customdetesl(
                controller: cancelBookingController.reasonController,
                hintText: 'Write here..',
              ),
              const SizedBox(height: 40),

              // Submission Section
              Obx(
                    () => CustomSuperButton(
                  text: cancelBookingController.isLoading.value
                      ? 'Loading...'
                      : 'Submit',
                  bgGradient: Appgradient.primaryGradient,
                  onTap: () {
                    if (!isYesselected) {
                      Get.snackbar(
                        "Notice",
                        "Please select 'Yes' to confirm cancellation",
                      );
                      return;
                    }

                    if (bookingId != null) {
                      cancelBookingController.cancelBooking(bookingId, context);
                    } else {
                      Get.snackbar("Error", "Booking ID not found!");
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}