import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../Services/Controller_view/expandedcardController.dart';
import '../../../core/route/route.dart';
import '../../widget/custom_textfield/custom_textfield.dart';
import '../homewigdet/recommended Classes/recommended_classes.dart';
import 'package:first_project/Parent_parsentScreen/widget/back_slash/back_slash.dart';

class Seedetels extends StatelessWidget {
  const Seedetels({super.key});

  @override
  Widget build(BuildContext context) {
    // Inject ExpandedPageController using GetX
    final ExpandedPageController controller =
    Get.put(ExpandedPageController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 100.h),

              // Back button to return to previous screen
              BackSlashButton(
                onTap: () => Get.back(),
              ),

              SizedBox(height: 40.h),

              // Search bar to filter classes by subject
              SimpleCard(
                controller: TextEditingController(),
                hintText: 'Search by subject',
                prefixicon: true,
                onChanged: (value) {
                  // Filter class list when user types
                  controller.filterBySubject(value);
                },
              ),

              SizedBox(height: 24.h),

              // Reactive UI using Obx (listens to controller changes)
              Obx(() {
                // Show loader while data is loading
                if (controller.isLoading.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 50),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                // Show message if no data found
                if (controller.activeClasses.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 50),
                      child: Text("No classes found from server"),
                    ),
                  );
                }

                // Grid view to show class cards
                return GridView.builder(
                  padding: EdgeInsets.only(top: 10.h),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Two cards per row
                    mainAxisSpacing: 12.h,
                    crossAxisSpacing: 12.w,
                    childAspectRatio: 0.68, // Card height control
                  ),
                  itemCount: controller.activeClasses.length,
                  itemBuilder: (context, index) {
                    final item = controller.activeClasses[index];
                    final props = item.properties;

                    return Exploerclasses(
                      selectindex: index,
                      imagepath:
                      props.tutorDetails.profilePicture ?? "",
                      tutorielname:
                      props.tutorDetails.fullName,
                      subjectName: props.subject,
                      level: props.level,
                      amount: props.pricePerHour,
                      onTap: () {
                        // Navigate to details screen with selected data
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
