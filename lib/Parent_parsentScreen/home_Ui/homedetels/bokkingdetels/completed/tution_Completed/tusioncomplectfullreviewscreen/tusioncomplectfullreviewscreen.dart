import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// Controllers
import '../../../../../../../Services/Controller_view/chatlogincontoller.dart';

// Routes & Utils
import '../../../../../../../core/route/route.dart';
// আপনার ফোল্ডার স্ট্রাকচার অনুযায়ী পাথ এডজাস্ট করা হয়েছে (৭ লেভেল আপ)
import '../../../../../../../unity/app_colors/app_gradient.dart';

// Widgets
// আপনার ফোল্ডার স্ট্রাকচার অনুযায়ী পাথ এডজাস্ট করা হয়েছে (৬ লেভেল আপ)
import '../../../../../../widget/custom_button/custom_button.dart';

class Tutioncomplectfullreviewscreen extends StatefulWidget {
  const Tutioncomplectfullreviewscreen({super.key});

  @override
  State<Tutioncomplectfullreviewscreen> createState() =>
      _Tutioncomplectfullreviewscreen();
}

class _Tutioncomplectfullreviewscreen
    extends State<Tutioncomplectfullreviewscreen> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    // Receive BookingModel from previous screen
    final dynamic data = Get.arguments;

    // ✅ Global Chat Controller খুঁজে নেওয়া (Get.find ব্যবহার করা ভালো যদি আগে Put করা থাকে)
    // যদি আগে Put না করা থাকে তবে Get.put কাজ করবে
    final chatLogic = Get.put(ChatLogicController());

    // Map data safely from BookingModel
    final String tutorName = data?.tutorDetails?.fullName ?? 'Unknown Tutor';
    final String subject =
        data?.classDetails?.properties?.subject ?? 'Subject not specified';
    final String classLevel = data?.classDetails?.properties?.level ?? 'N/A';
    final String address =
        data?.classDetails?.properties?.address ?? 'Location not specified';

    final String price = data?.totalPrice ??
        data?.classDetails?.properties?.pricePerHour ??
        '0.00';

    final String bio =
        data?.tutorDetails?.profile?.bio ?? 'No description available.';

    final String profileImage = (data?.tutorDetails?.profilePicture != null &&
        data.tutorDetails.profilePicture.isNotEmpty)
        ? data.tutorDetails.profilePicture
        : 'assets/backround/boking1.png';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Row: Back button & Favorite icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          onPressed: () => Get.back(),
                          icon: const Icon(
                            Icons.arrow_back_ios,
                            color: Color(0xff2563EB),
                            size: 18,
                          ),
                          label: Text(
                            'Back',
                            style: TextStyle(
                              color: const Color(0xff2563EB),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => isFavorite = !isFavorite),
                          child: Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite
                                  ? Colors.red
                                  : const Color(0xff2563EB),
                              size: 24.sp,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.h),

                    // Tutor Image
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: profileImage.startsWith('http')
                            ? Image.network(
                          profileImage,
                          width: 140.w,
                          height: 140.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(
                                'assets/backround/boking1.png',
                                width: 140.w,
                                height: 140.h,
                                fit: BoxFit.cover,
                              ),
                        )
                            : Image.asset(
                          profileImage,
                          width: 140.w,
                          height: 140.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // View Tutor Profile Button
                    Center(
                      child: SizedBox(
                        height: 36.h,
                        width: 160.w,
                        child: OutlinedButton(
                          onPressed: () {
                            if (data?.tutorDetails != null) {
                              Get.toNamed(
                                AppRoute.viewtotureprofile,
                                arguments: data.tutorDetails,
                              );
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xff2563EB),
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            'View Tutor Profile',
                            style: TextStyle(
                              color: const Color(0xff2563EB),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Tutor Name
                    Text(
                      tutorName,
                      style: TextStyle(
                        color: const Color(0xff2B2B2B),
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // Tutor Bio
                    Text(
                      bio,
                      style: TextStyle(
                        color: const Color(0xff888888),
                        fontSize: 15.sp,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.justify,
                    ),

                    SizedBox(height: 20.h),

                    // Class Details
                    _buildInfoText(subject, isBold: true),
                    _buildInfoText('Class $classLevel', isBold: true),
                    _buildInfoText('Group class', isBold: true),
                    _buildInfoText(address, isBold: true),

                    SizedBox(height: 24.h),

                    // Price
                    Text(
                      '\$$price/\$ monthly',
                      style: TextStyle(
                        color: const Color(0xff2563EB),
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Column(
                children: [
                  // Write a review Button
                  SizedBox(
                    width: double.infinity,
                    height: 54.h,
                    child: ElevatedButton(
                      onPressed: () {
                        if (data?.id != null) {
                          Get.toNamed(AppRoute.reviewpage, arguments: data.id);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1E3A8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Write a review',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // ✅ Chat with tutor Button (UPDATED)
                  Obx(() {
                    bool isLoading = chatLogic.isChatLoading.value;

                    return SizedBox(
                      width: double.infinity,
                      // হাইট নির্দিষ্ট না করে CustomSuperButton এর ডিফল্ট হাইট ব্যবহার করতে পারেন
                      // অথবা UI ঠিক রাখতে আগের মতো হাইট র‍্যাপার দিতে পারেন।
                      // সাধারণত CustomSuperButton এর নিজস্ব প্যাডিং থাকে।
                      child: CustomSuperButton(
                        text: isLoading ? "Opening..." : 'Chat with tutor',
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,

                        // লোডিং অবস্থায় ক্লিক ডিজেবল
                        onTap: isLoading
                            ? () {}
                            : () {
                          if (data?.tutorDetails?.id != null) {
                            chatLogic.initiateChat(
                              receiverId: data.tutorDetails!.id!,
                              name: data.tutorDetails?.fullName ??
                                  "Tutor",
                              profilePicture:
                              data.tutorDetails?.profilePicture ?? "",
                            );
                          } else {
                            Get.snackbar(
                                "Error", "Tutor information missing");
                          }
                        },
                        borderColor: const Color(0xff2563EB),
                        textGradient: Appgradient.primaryGradient,
                        // বাটনের হাইট যদি CustomSuperButton এ সেট করা থাকে তবে ঠিক আছে,
                        // না হলে এখানে কাস্টমাইজ করা যেতে পারে।
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for displaying detail text
  Widget _buildInfoText(String text, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: TextStyle(
          color: const Color(0xff2B2B2B),
          fontSize: 16.sp,
          fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}