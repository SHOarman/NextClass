import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../Services/Controller_view/FavoriteController.dart';
import '../../../../Services/Controller_view/expanded_card_controller.dart';
import '../../../../core/route/route.dart';
import '../../../widget/back_slash/back_slash.dart';
import '../../../widget/custom_textfield/custom_textfield.dart';
import '../../homewigdet/recommended Classes/recommended_classes.dart';

class Expendedpage extends StatelessWidget {
  const Expendedpage({super.key});

  @override
  Widget build(BuildContext context) {
    // কন্ট্রোলারগুলো ইনিশিয়ালাইজ করা
    final ExpandedPageController controller = Get.put(ExpandedPageController());
    final FavoriteController favController = Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 60.h),
              BackSlashButton(onTap: () => Get.back()),
              SizedBox(height: 20.h),
              SimpleCard(
                controller: TextEditingController(),
                hintText: 'Search Subject...',
                prefixicon: true,
                onChanged: (value) => controller.filterBySubject(value),
              ),
              SizedBox(height: 20.h),
              Obx(() {
                if (controller.isLoading.value) {
                  return SizedBox(height: 300.h, child: const Center(child: CircularProgressIndicator()));
                }

                if (controller.activeClasses.isEmpty) {
                  return SizedBox(height: 300.h, child: const Center(child: Text("No active classes available")));
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: controller.activeClasses.length,
                  itemBuilder: (context, index) {
                    final item = controller.activeClasses[index];
                    final props = item.properties;

                    // ফেভারিট চেক করার লজিক: বর্তমান আইটেমের ID কি ফেভারিট লিস্টে আছে?
                    final bool isAddedToFav = favController.favoriteClasses.any((fav) => fav.id == item.id);

                    return Exploerclasses(
                      selectindex: index,
                      imagepath: props.tutorDetails.profilePicture ?? "",
                      tutorielname: props.tutorDetails.fullName,
                      subjectName: props.subject,
                      level: props.level,
                      amount: props.pricePerHour,
                      isFavorite: isAddedToFav,
                      onFavoriteTap: () {
                        favController.toggleFavourite(item.id, index);
                      },
                      onTap: () {
                        Get.toNamed(AppRoute.recommendedTeacherDetails, arguments: item);
                      },
                    );
                  },
                );
              }),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}