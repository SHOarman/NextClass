import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../Services/Controller_view/FavoriteController.dart';
import '../../../../core/route/route.dart';
import '../../home_Ui/homewigdet/recommended Classes/recommended_classes.dart';
import '../../widget/back_slash/back_slash.dart';

class Favoritetutor extends StatelessWidget {
  const Favoritetutor({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController controller = Get.isRegistered<FavoriteController>()

        ? Get.find<FavoriteController>()

        : Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            //=================== Header Section ===================
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Row(
                children: [
                  BackSlashButton(onTap: () => Get.back()),
                  SizedBox(width: 20.w),
                  Text(
                    "My Favorites",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            //=================== Body Section ===================
            Expanded(
              child: Obx(() {
                //=================== Loading State ===================
                // if (controller.isLoading.value) {
                //   return const Center(
                //     child: CircularProgressIndicator(),
                //   );
                // }

                //=================== Empty State ===================
                if (controller.favoriteClasses.isEmpty) {
                  return _buildEmptyState();
                }

                //=================== Favorite Grid View ===================
                return _buildFavoriteGrid(controller);
              }),
            ),
          ],
        ),
      ),
    );
  }

  //=================== Favorite Grid View ===================
  Widget _buildFavoriteGrid(FavoriteController controller) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 0.72,
      ),
      itemCount: controller.favoriteClasses.length,
      itemBuilder: (context, index) {
        final item = controller.favoriteClasses[index];
        final props = item.properties;

        return Exploerclasses(
          selectindex: index,
          tutorId: item.id,
          imagepath: props.tutorDetails.profilePicture ?? "",
          tutorielname: props.tutorDetails.fullName,
          subjectName: props.subject,
          level: props.level,
          amount: props.pricePerHour,
          isFavorite: true, // যেহেতু এটি ফেভারিট পেজ, তাই সব হার্ট লাল থাকবে
          onFavoriteTap: () {
            controller.toggleFavourite(item);
          },
          onTap: () {
            Get.toNamed(AppRoute.recommendedTeacherDetails, arguments: item);
          },
        );
      },
    );
  }

  //=================== Empty State Widget ===================
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80.sp,
            color: Colors.grey[300],
          ),
          SizedBox(height: 16.h),
          Text(
            "No favorites yet!",
            style: TextStyle(
              fontSize: 18.sp,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            "Add some teachers to your favorite list.",
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}