import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Controllers
import 'package:first_project/Services/Controller_view/classes_controller.dart';
import 'package:first_project/teacher_presentScreen/home_ui/home_controller.dart';

// Widgets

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
                padding: EdgeInsets.fromLTRB(20, 50, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Profilesecation(),
                    SizedBox(height: 25),
                    _buildSearchBar(),
                    SizedBox(height: 25),
                    const Homecard(
                      title: 'Find the Right Tutor',
                      subtitle: 'Explore 100+ subjects nearby',
                      imagePath: 'assets/backround/girls.png',
                      iconname: 'Explore',
                    ),
                    SizedBox(height: 30),
                    _buildSectionLabel('Quick Categories'),
                    SizedBox(height: 15),
                    const HomeScreenCategories(),
                    SizedBox(height: 25),

                    // ======================== RECOMMENDED SECTION ========================
                    _buildSectionHeader(
                      'Recommended for You',
                      () => Get.toNamed(AppRoute.seDetels),
                    ),
                    SizedBox(height: 15),
                    _buildRecommendedList(homeController),

                    SizedBox(height: 25),

                    // ======================== NEARBY SECTION ========================
                    _buildSectionLabel('Nearby Classes (5km)'),
                    SizedBox(height: 15),
                    _buildNearbyGrid(parentHomeController),

                    SizedBox(height: 100),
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
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: const Color(0xff2B2B2B),
      ),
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
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            'See all',
            style: TextStyle(
              color: const Color(0xff2563EB),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  //======================horizantoly==============================
  Widget _buildRecommendedList(HomeController controller) {
    return SizedBox(
      height: 240,
      child: Obx(() {
        if (controller.isRecLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.recommendedClasses.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 40, color: Colors.grey),
                SizedBox(height: 10),
                Text(
                  "No ${controller.userSelectedSubject.value} classes found",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(left: 10),
          itemCount: controller.recommendedClasses.length,
          itemBuilder: (context, index) {
            final featureData = controller.recommendedClasses[index];
            return SizedBox(
              width: 180,
              child: Recommendedclasses(
                classData: ClassFeature.fromJson(featureData),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildNearbyGrid(ParentHomeController homeController) {
    return Obx(() {
      if (homeController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (homeController.locationController.latitude.value == 0.0) {
        return _buildLocationPlaceholder();
      }
      if (homeController.nearbyClasses.isEmpty) {
        return const Center(child: Text("No tutors nearby."));
      }

      return GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.70,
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
          Text(
            "Location needed for nearby tutors.",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
