// ... Imports ...

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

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

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 100.h),
              BackSlashButton(onTap: () => Get.back()),
              SizedBox(height: 40.h),
              SimpleCard(
                controller: TextEditingController(),
                hintText: 'Search Subject...',
                prefixicon: true,
                onChanged: (value) {
                  controller.filterBySubject(value);
                },
              ),
              SizedBox(height: 20.h),

              Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.activeClasses.isEmpty) {
                  return const Center(
                    child: Text("No active classes available"),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.70,
                  ),
                  itemCount: controller.activeClasses.length,
                  itemBuilder: (context, index) {
                    final item = controller.activeClasses[index];
                    final props = item.properties;

                    return Exploerclasses(
                      selectindex: index,
                      imagepath: props.tutorDetails.profilePicture ?? "", //
                      tutorielname: props.tutorDetails.fullName, //
                      subjectName: props.subject, //
                      level: props.level,
                      amount: props.pricePerHour.toString(), //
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
