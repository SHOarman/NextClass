import 'package:first_project/Services/Controller_view/FavoriteController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../home_Ui/homewigdet/recommended Classes/recommended_classes.dart';
import '../../widget/back_slash/back_slash.dart';

//=================== Favorite Tutor Screen ===================
class Favoritetutor extends StatelessWidget {
  const Favoritetutor({super.key});

  @override
  Widget build(BuildContext context) {
    //=================== Controller Injection ===================
    final FavoriteController controller = Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            //=================== Header Section ===================
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: LoveReacteds(
                onTap: () => Get.back(),
              ),
            ),

            //=================== Body Section ===================
            Expanded(
              child: Obx(() {
                //=================== Loading State ===================
                if (controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                //=================== Empty State ===================
                if (controller.favoriteClasses.isEmpty) {
                  return _buildEmptyState();
                }

                //=================== Favorite List ===================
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
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
          childAspectRatio: 0.72,
        ),
        itemCount: controller.favoriteClasses.length,
        itemBuilder: (context, index) {
          final item = controller.favoriteClasses[index];

          //=================== Favorite Item Card ===================
          return LoveReactedClasses(
            selectindex: index,
            imagepath: item.profilePicture,
            tutorielname: item.tutorName,
            subjectName: item.properties.subject,
            classname: "Active Class",
            amount: item.properties.price,
            onToggle: () {
              //=================== Toggle Favorite ===================
              controller.toggleFavourite(item.id, index);
            },
          );
        },
      ),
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
            "Go back and add some classes to your list.",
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
