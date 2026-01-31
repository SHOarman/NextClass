import 'package:flutter/material.dart';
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
    final ExpandedPageController controller = Get.put(ExpandedPageController());
    final FavoriteController favController = Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 60),
              BackSlashButton(onTap: () => Get.back()),
              const SizedBox(height: 20),
              SimpleCard(
                controller: TextEditingController(),
                hintText: 'Search Subject...',
                prefixicon: true,
                onChanged: (value) => controller.filterBySubject(value),
              ),
              const SizedBox(height: 20),
              Obx(() {
                if (controller.isLoading.value) {
                  return const SizedBox(height: 300, child: Center(child: CircularProgressIndicator()));
                }

                if (controller.activeClasses.isEmpty) {
                  return const SizedBox(height: 300, child: Center(child: Text("No active classes available")));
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
                    final props = item.properties;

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
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}