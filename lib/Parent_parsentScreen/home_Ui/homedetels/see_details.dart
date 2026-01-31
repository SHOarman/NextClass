import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../Services/Controller_view/expanded_card_controller.dart';
import '../../../../Services/Controller_view/FavoriteController.dart'; // ফেভারিট কন্ট্রোলার ইমপোর্ট
import '../../../core/route/route.dart';
import '../../widget/custom_textfield/custom_textfield.dart';
import '../homewigdet/recommended Classes/recommended_classes.dart';
import 'package:first_project/Parent_parsentScreen/widget/back_slash/back_slash.dart';

class Seedetels extends StatelessWidget {
  const Seedetels({super.key});

  @override
  Widget build(BuildContext context) {
    // কন্ট্রোলারগুলো ইনজেক্ট করা
    final ExpandedPageController controller = Get.put(ExpandedPageController());
    final FavoriteController favController = Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 100.h),

              // ব্যাক বাটন
              BackSlashButton(onTap: () => Get.back()),

              SizedBox(height: 40.h),

              // সার্চ বার
              SimpleCard(
                controller: TextEditingController(),
                hintText: 'Search by subject',
                prefixicon: true,
                onChanged: (value) {
                  controller.filterBySubject(value);
                },
              ),

              SizedBox(height: 24.h),

              // Obx ব্যবহার করে ডাটা লিসেন করা
              Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 100),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                if (controller.activeClasses.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 100),
                      child: Text("No classes found from server"),
                    ),
                  );
                }

                return GridView.builder(
                  padding: EdgeInsets.only(top: 10.h, bottom: 20.h),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.70, // কার্ডের হাইট ঠিক রাখা হয়েছে
                  ),
                  itemCount: controller.activeClasses.length,
                  itemBuilder: (context, index) {
                    final item = controller.activeClasses[index];
                    final props = item.properties;

                    // ফেভারিট চেক করার লজিক (কন্ট্রোলারের লিস্টে এই আইডি আছে কি না)
                    final bool isAddedToFav = favController.favoriteClasses
                        .any((favItem) => favItem.id == item.id);

                    return Exploerclasses(
                      selectindex: index,
                      imagepath: props.tutorDetails.profilePicture ?? "",
                      tutorielname: props.tutorDetails.fullName,
                      subjectName: props.subject,
                      level: props.level,
                      amount: props.pricePerHour,

                      // ফেভারিট স্ট্যাটাস পাস করা
                      isFavorite: isAddedToFav,

                      // ফেভারিট বাটনে ক্লিক করলে কি হবে
                      onFavoriteTap: () {
                        favController.toggleFavourite(item.id, index);
                      },

                      onTap: () {
                        Get.toNamed(
                          AppRoute.recommendedTeacherDetails,
                          arguments: item,
                        );
                      },
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}