import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../Services/Controller_view/favorite_controller.dart';
import '../../../../Services/Controller_view/expanded_card_controller.dart';
import '../../../../core/route/route.dart';
import '../../../widget/back_slash/back_slash.dart';
import '../../../widget/custom_textfield/custom_textfield.dart';
import '../../homewigdet/recommended Classes/recommended_classes.dart';

class Expendedpage extends StatelessWidget {
  const Expendedpage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ExpandedPageController());
    final favController = Get.put(FavoriteController());

    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              BackSlashButton(onTap: () => Get.back()),
              const SizedBox(height: 20),
              SimpleCard(
                controller: searchController,
                hintText: 'Search Subject...',
                prefixicon: true,
                onChanged: (value) => controller.filterBySubject(value),
              ),
              const SizedBox(height: 20),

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
                    child: Center(child: Text("No active classes available")),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.72,
                  ),

                  itemCount: controller.activeClasses.length,
                  itemBuilder: (context, index) {
                    final item = controller.activeClasses[index];

                    return Obx(() {
                      final bool isFav = favController.isFavorite(item.id);

                      return Exploerclasses(
                        selectindex: index,
                        tutorId: item.id,
                        imagepath:
                            item.properties.tutorDetails.profilePicture ?? "",
                        tutorielname: item.properties.tutorDetails.fullName,
                        subjectName: item.properties.subject,
                        level: item.properties.level,
                        amount: item.properties.pricePerHour,
                        isFavorite: isFav,
                        //
                        onFavoriteTap: () {
                          favController.toggleFavourite(item);
                        },
                        onTap: () => Get.toNamed(
                          AppRoute.recommendedTeacherDetails,
                          arguments: item,
                        ),
                      );
                      // })

                      // itemCount: controller.activeClasses.length,
                      // itemBuilder: (context, index) {
                      //   final item = controller.activeClasses[index];
                      //   final props = item.properties;
                      //
                      //   return Obx(() {
                      //     final bool isFav = favController.isFavorite(item.id);
                      //   return Exploerclasses(
                      //     selectindex: index,
                      //     tutorId: item.id ?? 0,
                      //     imagepath: props?.tutorDetails.profilePicture ?? "",
                      //     tutorielname: props?.tutorDetails.fullName ?? "No Name",
                      //     subjectName: props?.subject ?? "N/A",
                      //     level: props?.level ?? "N/A",
                      //     amount: props?.pricePerHour ?? "0",
                      //     isFavorite: isFav,
                      //     onFavoriteTap: () {
                      //       print("Favorite Clicked for ID: ${item.id}");
                      //       favController.toggleFavourite(item);
                      //     },
                      //     onTap: () => Get.toNamed(AppRoute.recommendedTeacherDetails, arguments: item),
                      //   );
                    });
                  },
                );
              }),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
