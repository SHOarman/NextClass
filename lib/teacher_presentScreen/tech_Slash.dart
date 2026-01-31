// ignore_for_file: file_names
// Verified: filename is tech_slash.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// Import your controllers and widgets correctly
import '../Parent_parsentScreen/auth_Screen/auth_controller/parsent_tutor_reg_controller/parsent_tutor_reg_controller.dart';
import '../Parent_parsentScreen/widget/custom_textfield/custom_textfield.dart';
import '../Parent_parsentScreen/widget/custom_button/custom_button.dart';
import '../core/route/general_controller/date_controller.dart';
import '../core/route/general_controller/imagepickurecontroller.dart';
import '../unity/app_colors/app_gradient.dart';
import 'Techechercontrler/techercotroler.dart';
import 'package:first_project/teacher_presentScreen/techerall_widget/techerall_widget.dart'; // Ensure this path is correct
import 'package:first_project/core/route/route.dart';

class TechSlash extends StatelessWidget {
  const TechSlash({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ FIX: Use Get.put() to initialize controllers
    final TechSlashController techController = Get.put(TechSlashController());
    final ImagePickureController imagepickureController = Get.put(
      ImagePickureController(),
    );
    final DateController dateController = Get.put(DateController());

    final ParsenttutorRegController parsenttutorRegController = Get.put(
      ParsenttutorRegController(),
    );

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            Image.asset('assets/backround/a_20 1.png'),
            const SizedBox(height: 14),
            Center(child: Image.asset('assets/backround/Frame 4 (1).png')),
            const SizedBox(height: 20),
            const Text(
              'How long have you been teaching?',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xff2B2B2B),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            /// ===========================
            ///     CHECKBOX
            /// ===========================
            Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Checkbox(
                    activeColor: const Color(0xff2563EB),
                    value: techController.isCurrentlyTeaching.value,
                    onChanged: (value) {
                      techController.isCurrentlyTeaching.value = value!;
                      // ✅ Update the main controller for API
                      parsenttutorRegController.currentlyTeaching = value;
                    },
                  ),
                  const Text(
                    "Currently Teaching",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xff2563EB),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: const [
                Expanded(
                  child: Text(
                    'From',
                    style: TextStyle(color: Color(0xff2563EB), fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Text(
                    'To',
                    style: TextStyle(color: Color(0xff2563EB), fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                /// FROM
                Expanded(
                  child: TecherallWidget(
                    controller: parsenttutorRegController.fromDateController,
                    hintText: 'DD/MM/YYYY',
                    svgPath: "assets/icon/newnew.svg",
                    readOnly: true,
                    onIconTap: () {
                      dateController.selectDate(context, isFromDate: true);
                    },
                  ),
                ),
                const SizedBox(width: 12),

                /// TO
                Expanded(
                  child: TecherallWidget(
                    controller: parsenttutorRegController.toDateController,
                    hintText: 'DD/MM/YYYY',
                    svgPath: "assets/icon/newnew.svg",
                    readOnly: true,
                    onIconTap: () {
                      dateController.selectDate(context, isFromDate: false);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            const Text(
              'Certifications (NIE cert, ABRSM)',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            /// UPLOAD BOX
            Obx(() {
              return GestureDetector(
                onTap: () {
                  imagepickureController.getImage();
                },
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xffF3F5F9),
                    borderRadius: BorderRadius.circular(8),
                    image: imagepickureController.selectedImagePath.value == ''
                        ? null
                        : DecorationImage(
                      image: FileImage(
                        File(
                          imagepickureController.selectedImagePath.value,
                        ),
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: imagepickureController.selectedImagePath.value == ''
                      ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/icon/upload.svg'),
                      const SizedBox(height: 10),
                      const Text(
                        'Upload image or pdf',
                        style: TextStyle(
                          color: Color(0xff888888),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  )
                      : null,
                ),
              );
            }),

            const SizedBox(height: 30),

            const Text(
              'Personal Education Level',
              style: TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            SimpleCard(
              controller: parsenttutorRegController.personalEduLevelController,
              hintText: 'Write here.......',
            ),
            const SizedBox(height: 34),

            // Submit Button
            CustomSuperButton(
              text: 'Submit',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              onTap: () async {
                await parsenttutorRegController.registerTutor(context);
              },
              bgGradient: const LinearGradient(
                colors: [Color(0xff2563EB), Color(0xff2563EB)],
              ),
            ),

            const SizedBox(height: 16),

            CustomSuperButton(
              text: 'skip',
              fontWeight: FontWeight.bold,
              fontSize: 20,
              onTap: () {
                Get.toNamed(AppRoute.home2);
              },
              borderColor: const Color(0xff2563EB),
              textGradient: Appgradient.primaryGradient,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}