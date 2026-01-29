// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'package:get/get.dart';
//
// //======================== Controllers ========================
// import 'package:first_project/Services/Controller_view/classes_controller.dart';
//
// //======================== Screens & Widgets ========================
// import 'package:first_project/Parent_parsentScreen/home_Ui/allow_location/allow_location.dart';
// import 'package:first_project/Parent_parsentScreen/home_Ui/homewigdet/recommended%20Classes/recommended_classes.dart';
// import 'package:first_project/core/route/route.dart';
// import 'package:first_project/Parent_parsentScreen/widget/category/category.dart';
// import 'package:first_project/Parent_parsentScreen/widget/custom_textfield/custom_textfield.dart';
// import 'package:first_project/Parent_parsentScreen/widget/home_card/home_card.dart';
// import 'package:first_project/Parent_parsentScreen/widget/nav_button/nav_button.dart';
// import 'package:first_project/Parent_parsentScreen/widget/profile_section/profile_section.dart';
//
// import '../../../Services/Controller_view/recommend_controlller.dart';
//
// //======================== Home Details Screen ========================
// class Homedetels extends StatelessWidget {
//   const Homedetels({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     //======================== Initialize Controller ========================
//     // Parent home controller for fetching classes and location-based data
//     final ParentHomeController homeController = Get.put(ParentHomeController());
//     final RecommendedController controller = Get.put(RecommendedController());
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       //======================== Bottom Navigation ========================
//       bottomNavigationBar: const NavButton(selectIndex: 0),
//
//       //======================== Pull To Refresh ========================
//       body: RefreshIndicator(
//         color: const Color(0xff2563EB),
//         onRefresh: () async {
//           // Refresh approved classes from server
//           await homeController.fetchApprovedClasses();
//         },
//
//         child: SingleChildScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           child: Stack(
//             children: [
//               //======================== Top Gradient Background ========================
//               Container(
//                 width: double.infinity,
//                 height: 220.h,
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [Color(0xffd9cdf2), Color(0xffffffff)],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                 ),
//               ),
//
//               Padding(
//                 padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 20.h),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     //======================== Profile Section ========================
//                     const Profilesecation(),
//                     SizedBox(height: 25.h),
//
//                     //======================== Search Bar ========================
//                     _buildSearchBar(),
//                     SizedBox(height: 25.h),
//
//                     //======================== Hero Card ========================
//                     const Homecard(
//                       title: 'Find the Right Tutor',
//                       subtitle: 'Explore 100+ subjects nearby',
//                       imagePath: 'assets/backround/girls.png',
//                       iconname: 'Explore',
//                     ),
//
//                     SizedBox(height: 30.h),
//
//                     //======================== Categories Section ========================
//                     Text(
//                       'Quick Categories',
//                       style: TextStyle(
//                         fontSize: 18.sp,
//                         fontWeight: FontWeight.bold,
//                         color: const Color(0xff2B2B2B),
//                       ),
//                     ),
//                     SizedBox(height: 15.h),
//                     const HomeScreenCategories(),
//
//                     SizedBox(height: 25.h),
//
//                     //======================== Recommended Header ========================
//                     // _buildSectionHeader(
//                     //   'Recommended ',
//                     //   () => Get.toNamed(AppRoute.seDetels),
//                     // ),
//                     // SizedBox(height: 15.h),
//
//                     //======================== Recommended Header ========================
//                     _buildSectionHeader(
//                       'Recommended Classes',
//                       () => Get.toNamed(AppRoute.seDetels),
//                     ),
//                     SizedBox(height: 15.h),
//
//                     //======================== Recommended Horizontal List ========================
//                     // Homedetels স্ক্রিনের Recommended সেকশন
//                     SizedBox(
//                       height: 240.h,
//                       child: Obx(() {
//                         if (controller.isLoading.value) {
//                           return const Center(
//                             child: CircularProgressIndicator(),
//                           );
//                         }
//                         if (controller.recommendedList.isEmpty) {
//                           return const Center(child: Text("No classes found"));
//                         }
//
//                         return ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           padding: EdgeInsets.only(left: 20.w),
//                           itemCount: controller.recommendedList.length,
//                           itemBuilder: (context, index) {
//                             final item = controller.recommendedList[index];
//                             final props = item.properties;
//
//                             return Container(
//                               width: 160.w,
//                               margin: EdgeInsets.only(
//                                 right: 15.w,
//                                 bottom: 10.h,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: const Color(0xffF8FAFC),
//                                 borderRadius: BorderRadius.circular(15.r),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withValues(alpha: 0.05),
//                                     blurRadius: 10,
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.vertical(
//                                       top: Radius.circular(15.r),
//                                     ),
//                                     child: Image.network(
//                                       item.profilePicture ?? "",
//                                       height: 105.h,
//                                       width: double.infinity,
//                                       fit: BoxFit.cover,
//                                       errorBuilder: (ctx, err, stack) =>
//                                           Image.asset(
//                                             'assets/backround/girls.png',
//                                             fit: BoxFit.cover,
//                                           ),
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.all(10.r),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           item.tutorName ?? "Tutor",
//                                           style: TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize: 14.sp,
//                                           ),
//                                           maxLines: 1,
//                                         ),
//                                         Text(
//                                           props?.subject ?? "Subject",
//                                           style: TextStyle(
//                                             fontSize: 12.sp,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         Text(
//                                           "Class ${props?.level ?? 'N/A'}",
//                                           style: TextStyle(
//                                             fontSize: 12.sp,
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         SizedBox(height: 8.h),
//                                         Text(
//                                           "\$${props?.pricePerHour ?? '0'}/monthly",
//                                           style: TextStyle(
//                                             color: Color(0xff2563EB),
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         );
//                       }),
//                     ),
//
//                     //======================== Recommended Banner ========================
//                     _buildRecommendedBanner(),
//
//                     SizedBox(height: 30.h),
//
//                     //======================== Nearby Classes ========================
//                     Text(
//                       'Nearby Classes (5km)',
//                       style: TextStyle(
//                         fontSize: 18.sp,
//                         fontWeight: FontWeight.bold,
//                         color: const Color(0xff2B2B2B),
//                       ),
//                     ),
//                     SizedBox(height: 15.h),
//
//                     //======================== Nearby Classes List ========================
//                     Obx(() {
//                       // Loading state
//                       if (homeController.isLoading.value) {
//                         return const Center(child: CircularProgressIndicator());
//                       }
//
//                       // Location permission not granted
//                       if (homeController.locationController.latitude.value ==
//                           0.0) {
//                         return _buildLocationPlaceholder();
//                       }
//
//                       // Empty data state
//                       if (homeController.nearbyClasses.isEmpty) {
//                         return _buildEmptyState();
//                       }
//
//                       // Grid view of nearby classes
//                       return GridView.builder(
//                         padding: EdgeInsets.zero,
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           mainAxisSpacing: 10.h,
//                           crossAxisSpacing: 10.w,
//                           childAspectRatio: 0.70,
//                         ),
//                         itemCount: homeController.nearbyClasses.length,
//                         itemBuilder: (context, index) {
//                           final data = homeController.nearbyClasses[index];
//                           return Recommendedclasses(
//                             key: ValueKey("nearby_${data.id}"),
//                             classData: data,
//                           );
//                         },
//                       );
//                     }),
//
//                     SizedBox(height: 100.h),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   //======================== Helper Widgets ========================
//
//   // Search bar with filter button
//   Widget _buildSearchBar() {
//     return Row(
//       children: [
//         Expanded(
//           child: SimpleCard(
//             controller: TextEditingController(),
//             hintText: 'Search for tutors or subjects...',
//             prefixicon: true,
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Section header with "See all" action
//   Widget _buildSectionHeader(String title, VoidCallback onTap) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//         ),
//         GestureDetector(
//           onTap: onTap,
//           child: Text(
//             'See all',
//             style: TextStyle(
//               color: const Color(0xff2563EB),
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Recommended banner UI
//   Widget _buildRecommendedBanner() {
//     return Container(
//       height: 150.h,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(15.r),
//         image: const DecorationImage(
//           image: AssetImage('assets/backround/Rectangle 5047.png'),
//           fit: BoxFit.cover,
//         ),
//       ),
//       child: Stack(
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(15.r),
//               color: Colors.black.withValues(alpha: 0.1),
//             ),
//           ),
//           Center(
//             child: Text(
//               "Special Offers for You",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.bold,
//                 shadows: const [Shadow(blurRadius: 4, color: Colors.black45)],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Empty state when no tutors found
//   Widget _buildEmptyState() {
//     return Center(
//       child: Column(
//         children: [
//           SizedBox(height: 20.h),
//           Icon(Icons.search_off, size: 50.sp, color: Colors.grey.shade400),
//           SizedBox(height: 10.h),
//           Text(
//             'No tutors found in your area.',
//             style: TextStyle(color: Colors.grey, fontSize: 14.sp),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Location permission placeholder
//   Widget _buildLocationPlaceholder() {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(20.r),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(15.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         children: [
//           Icon(Icons.location_on, color: const Color(0xff2563EB), size: 30.sp),
//           SizedBox(height: 10.h),
//           Text(
//             'Please enable location to find tutors nearby',
//             style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 15.h),
//           ElevatedButton(
//             onPressed: () => Get.dialog(AllowLocationDialog()),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xff2563EB),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8.r),
//               ),
//             ),
//             child: const Text(
//               'Allow Location Access',
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// Controllers
import 'package:first_project/Services/Controller_view/classes_controller.dart';
import 'package:first_project/teacher_presentScreen/home_ui/home_controller.dart';

// Widgets
import 'package:first_project/Parent_parsentScreen/home_Ui/allow_location/allow_location.dart';
import 'package:first_project/Parent_parsentScreen/home_Ui/homewigdet/recommended%20Classes/recommended_classes.dart';
import 'package:first_project/core/route/route.dart';
import 'package:first_project/Parent_parsentScreen/widget/category/category.dart';
import 'package:first_project/Parent_parsentScreen/widget/custom_textfield/custom_textfield.dart';
import 'package:first_project/Parent_parsentScreen/widget/home_card/home_card.dart';
import 'package:first_project/Parent_parsentScreen/widget/nav_button/nav_button.dart';
import 'package:first_project/Parent_parsentScreen/widget/profile_section/profile_section.dart';
import 'package:first_project/Services/model_class/usershow_model.dart';

class Homedetels extends StatelessWidget {
  const Homedetels({super.key});

  @override
  Widget build(BuildContext context) {
    final ParentHomeController parentHomeController = Get.put(ParentHomeController());
    final HomeController homeController = Get.put(HomeController());

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const NavButton(selectIndex: 0),
      body: RefreshIndicator(
        color: const Color(0xff2563EB),
        onRefresh: () => homeController.refreshAllData(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Stack(
            children: [
              _buildGradientBg(),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Profilesecation(),
                    SizedBox(height: 25.h),
                    _buildSearchBar(),
                    SizedBox(height: 25.h),
                    const Homecard(
                      title: 'Find the Right Tutor',
                      subtitle: 'Explore 100+ subjects nearby',
                      imagePath: 'assets/backround/girls.png',
                      iconname: 'Explore',
                    ),
                    SizedBox(height: 30.h),
                    _buildSectionLabel('Quick Categories'),
                    SizedBox(height: 15.h),
                    const HomeScreenCategories(),
                    SizedBox(height: 25.h),

                    // ======================== RECOMMENDED SECTION ========================
                    _buildSectionHeader(
                      'Recommended for You',
                          () => Get.toNamed(AppRoute.seDetels),
                    ),
                    SizedBox(height: 15.h),
                    _buildRecommendedList(homeController),

                    SizedBox(height: 25.h),

                    // ======================== NEARBY SECTION ========================
                    _buildSectionLabel('Nearby Classes (5km)'),
                    SizedBox(height: 15.h),
                    _buildNearbyGrid(parentHomeController),

                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------- UI Helpers --------------------------

  Widget _buildGradientBg() {
    return Container(
      width: double.infinity,
      height: 220.h,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffd9cdf2), Color(0xffffffff)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: const Color(0xff2B2B2B)),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: SimpleCard(
            controller: TextEditingController(),
            hintText: 'Search for tutors or subjects...',
            prefixicon: true,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
        GestureDetector(
          onTap: onTap,
          child: Text(
            'See all',
            style: TextStyle(color: const Color(0xff2563EB), fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  // ✅ হরিজন্টাল লিস্ট এবং ডাটা না থাকলে ডাইনামিক মেসেজ দেখানো
  Widget _buildRecommendedList(HomeController controller) {
    return SizedBox(
      height: 240.h,
      child: Obx(() {
        if (controller.isRecLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // যদি ডাটা না থাকে
        if (controller.recommendedClasses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 40.sp, color: Colors.grey),
                SizedBox(height: 10.h),
                Text(
                  "No ${controller.userSelectedSubject.value} classes found", // ডাইনামিক মেসেজ
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(left: 10.w),
          itemCount: controller.recommendedClasses.length,
          itemBuilder: (context, index) {
            final featureData = controller.recommendedClasses[index];
            return SizedBox(
              width: 180.w, // হরিজন্টাল স্ক্রলিংয়ের জন্য প্রস্থ নির্দিষ্ট
              child: Recommendedclasses(
                classData: ClassFeature.fromJson(featureData), // মডেলে কনভার্ট
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildNearbyGrid(ParentHomeController homeController) {
    return Obx(() {
      if (homeController.isLoading.value) return const Center(child: CircularProgressIndicator());
      if (homeController.locationController.latitude.value == 0.0) return _buildLocationPlaceholder();
      if (homeController.nearbyClasses.isEmpty) return const Center(child: Text("No tutors nearby."));

      return GridView.builder(
        padding: EdgeInsets.zero, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, mainAxisSpacing: 10.h, crossAxisSpacing: 10.w, childAspectRatio: 0.70,
        ),
        itemCount: homeController.nearbyClasses.length,
        itemBuilder: (context, index) {
          final data = homeController.nearbyClasses[index];
          return Recommendedclasses(classData: data);
        },
      );
    });
  }

  Widget _buildLocationPlaceholder() {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.location_off, color: Colors.grey, size: 40),
          Text("Location needed for nearby tutors.", style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
        ],
      ),
    );
  }
}