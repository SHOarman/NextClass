import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:first_project/Services/Controller_view/create_a_class.dart';
import '../../core/route/route.dart';
import '../techerall_widget/customcard/customcard.dart';

class Activepage extends StatelessWidget {
  const Activepage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Initialize or find the controller
    final ClassesController controller = Get.put(ClassesController());

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.activeList.isEmpty) {
          return const Center(
            child: Text(
              "No active classes found",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
          itemCount: controller.activeList.length,
          itemBuilder: (context, index) {
            // Get data for the current item
            var item = controller.activeList[index];
            var props = item.properties;

            // Extract values safely
            String subject = props?.subject ?? "Untitled Subject";
            String level = props?.level != null
                ? "Class ${props!.level}"
                : "N/A";

            // Determine if it's Group or Individual
            bool isGroup = props?.isGroupClass ?? false;
            String groupStatus = isGroup ? "Group Class" : "Individual Class";

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CustomCardnew(
                title: subject, // e.g., Mathematics
                subtitle: level, // e.g., Class 6-10
                iconName: groupStatus, // e.g., Group Class
                onTap: () {
                  // Navigation to Ongoing Details Screen
                  // Passing the specific class 'item' to filter bookings in the next screen
                  Get.toNamed(
                    AppRoute.onlodingdetelsscreen,
                    arguments: item,
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}