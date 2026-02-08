import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../Services/Controller_view/favorite_controller.dart';
import '../../../Services/Controller_view/expanded_card_controller.dart';
import '../../../core/route/route.dart';
import '../../widget/back_slash/back_slash.dart';
import '../../widget/custom_textfield/custom_textfield.dart';
import '../homewigdet/recommended Classes/recommended_classes.dart';

class Seedetels extends StatelessWidget {
  const Seedetels({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ExpandedPageController());
    final favController = Get.put(FavoriteController());
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(height: 20.h),
                BackSlashButton(onTap: () => Get.back()),
                SizedBox(height: 40.h),

                SimpleCard(
                  controller: searchController,
                  hintText: 'Search by subject',
                  prefixicon: true,
                  onChanged: (value) => controller.filterBySubject(value),
                ),
                SizedBox(height: 24.h),

                Obx(() {
                  if (controller.isLoading.value) {
                    return const SizedBox(
                      height: 300,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.activeClasses.isEmpty) {
                    return const SizedBox(
                      height: 300,
                      child: Center(child: Text("No classes available")),
                    );
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.activeClasses.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12.h,
                      crossAxisSpacing: 12.w,
                      childAspectRatio: 0.70,
                    ),
                    itemBuilder: (context, index) {
                      final item = controller.activeClasses[index];
                      final props = item.properties;

                      return Obx(() {
                        final bool isFav = favController.isFavorite(item.id);

                        return Exploerclasses(
                          selectindex: index,
                          tutorId: item.id,
                          imagepath: props.tutorDetails.profilePicture ?? "",
                          tutorielname: props.tutorDetails.fullName,
                          subjectName: props.subject,
                          level: props.level,
                          amount: props.pricePerHour,
                          isFavorite: isFav,
                          onFavoriteTap: () {
                            debugPrint("Favorite Clicked for ID: ${item.id}");
                            favController.toggleFavourite(item);
                          },
                          onTap: () {
                            Get.toNamed(
                              AppRoute.recommendedTeacherDetails,
                              arguments: item,
                            );
                          },
                        );
                      });
                    },
                  );
                }),
                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
