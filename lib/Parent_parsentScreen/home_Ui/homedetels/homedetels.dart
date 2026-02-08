import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:first_project/Services/Controller_view/classes_controller.dart';
import 'package:first_project/teacher_presentScreen/home_ui/home_controller.dart';
import 'package:first_project/Services/Controller_view/favorite_controller.dart';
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
    final ParentHomeController parentHomeController = Get.put(
      ParentHomeController(),
    );
    final HomeController homeController = Get.put(HomeController());
    final FavoriteController favController = Get.put(FavoriteController());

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
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //==============profileSecation===========================================
                    const Profilesecation(),

                    //==============profileSecation===========================================
                    const SizedBox(height: 25),
                    _buildSearchBar(homeController, parentHomeController),
                    const SizedBox(height: 25),
                    const Homecard(
                      title: 'Find the Right Tutor',
                      subtitle: 'Explore 100+ subjects nearby',
                      imagePath: 'assets/backround/girls.png',
                      iconname: 'Explore',
                    ),
                    const SizedBox(height: 30),
                    _buildSectionLabel('Quick Categories'),
                    const SizedBox(height: 15),
                    const HomeScreenCategories(),
                    const SizedBox(height: 25),

                    // ======================== RECOMMENDED SECTION ========================
                    _buildSectionHeader(
                      'Recommended for You',
                      () => Get.toNamed(AppRoute.seDetels),
                    ),
                    const SizedBox(height: 15),
                    _buildRecommendedList(homeController, favController),

                    const SizedBox(height: 25),

                    // ======================== NEARBY SECTION ========================
                    _buildSectionLabel('Nearby Classes (5km)'),
                    const SizedBox(height: 15),
                    _buildNearbyGrid(parentHomeController, favController),

                    const SizedBox(height: 100),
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
      height: 220,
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
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xff2B2B2B),
      ),
    );
  }

  Widget _buildSearchBar(
    HomeController homeCtrl,
    ParentHomeController parentCtrl,
  ) {
    return Row(
      children: [
        Expanded(
          child: SimpleCard(
            controller: TextEditingController(),
            hintText: 'Search Subject...',
            prefixicon: true,
            onChanged: (value) {
              homeCtrl.filterRecommended(value);
              parentCtrl.filterNearby(value);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onTap,
          child: const Text(
            'See all',
            style: TextStyle(
              color: Color(0xff2563EB),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // ======================== Horizontal List (Recommended Section) ========================
  Widget _buildRecommendedList(
    HomeController controller,
    FavoriteController favController,
  ) {
    return SizedBox(
      height: 240,
      child: Obx(() {
        if (controller.isRecLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.recommendedClasses.isEmpty) {
          return const Center(child: Text("No classes found"));
        }

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 10),
          itemCount: controller.recommendedClasses.length,
          itemBuilder: (context, index) {
            final featureData = controller.recommendedClasses[index];
            final classItem = ClassFeature.fromJson(featureData);

            return SizedBox(
              width: 180,
              child: Recommendedclasses(
                classData: classItem,
                heroTag: "recommended_${classItem.id}",
              ),
            );
          },
        );
      }),
    );
  }

  // ======================== Nearby Grid Section ========================
  Widget _buildNearbyGrid(
    ParentHomeController homeController,
    FavoriteController favController,
  ) {
    return Obx(() {
      if (homeController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (homeController.nearbyClasses.isEmpty) {
        return const Center(child: Text("No tutors nearby."));
      }

      return GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.70,
        ),
        itemCount: homeController.nearbyClasses.length,
        itemBuilder: (context, index) {
          final data = homeController.nearbyClasses[index];

          return Recommendedclasses(
            classData: data,
            heroTag: "nearby_${data.id}",
          );
        },
      );
    });
  }
}
