import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Services/Controller_view/favorite_controller.dart';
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
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  BackSlashButton(onTap: () => Get.back()),
                  SizedBox(width: 20),
                  Text(
                    "My Favorites",
                    style: TextStyle(
                      fontSize: 22,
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
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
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
          isFavorite: true,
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
          Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            "No favorites yet!",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Add some teachers to your favorite list.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
