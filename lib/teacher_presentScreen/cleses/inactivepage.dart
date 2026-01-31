import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:first_project/Services/Controller_view/create_a_class.dart';
import '../../core/route/route.dart';

// Custom card widget
import '../techerall_widget/customcard/customcard.dart';

class InactivePage extends StatelessWidget {
  const InactivePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final ClassesController controller = Get.put(ClassesController());

    return Scaffold(
      body: Obx(() {
        //===================== Loading State =====================
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2563EB)),
          );
        }

        //===================== Empty State =======================
        if (controller.inactiveList.isEmpty) {
          return const Center(
            child: Text(
              "No inactive classes found",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          );
        }

        //===================== Inactive Classes List =============
        return ListView.builder(
          padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
          itemCount: controller.inactiveList.length,
          itemBuilder: (context, index) {
            final item = controller.inactiveList[index];
            final props = item.properties;

            // Extract class data
            final String subject = props?.subject ?? "Untitled Subject";
            final String level = props?.level != null ? "Class ${props!.level}" : "N/A";
            final bool isGroup = props?.isGroupClass ?? false;
            final String groupStatus = isGroup ? "Group Class" : "Individual Class";

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CustomCardnew(
                title: subject,
                subtitle: level,
                iconName: groupStatus,
                imagePath: 'assets/backround/boking1.png',

                // Navigate to details screen on tap
                fullscrenonTap: () {
                  debugPrint("Navigating to Inactive Details with ID: ${item.id}");
                  Get.toNamed(
                    AppRoute.inacriveongoingdetelsscreen,
                    arguments: item, // Pass the full object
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