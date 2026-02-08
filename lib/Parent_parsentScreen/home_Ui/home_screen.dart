import 'package:first_project/Parent_parsentScreen/home_Ui/allow_location/allow_location.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Services/Controller_view/recommend_controlller.dart';
import '../../core/route/general_controller/general_controller.dart';
import '../../core/route/route.dart';
import '../../unity/app_colors/app_gradient.dart';
import '../auth_Screen/auth_controller/parsent_tutor_reg_controller/parsent_tutor_reg_controller.dart';
import '../widget/custom_textfield/custom_textfield.dart';
import '../widget/custom_button/custom_button.dart';
import '../widget/coustomcard/coustomcard.dart';

class HomeScreen extends StatelessWidget {
  final GeneralAppController controller = Get.put(GeneralAppController());
  final Card2 card2Controller = Get.put(Card2());
  final ParsenttutorRegController parsenttutorRegController = Get.put(
    ParsenttutorRegController(),
  );

  final RecommendedController recommendedController = Get.put(
    RecommendedController(),
  );

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60),
                Center(child: Image.asset('assets/backround/a_20 1.png')),
                SizedBox(height: 14),
                Center(child: Image.asset('assets/backround/Frame 4 (1).png')),
                SizedBox(height: 25),

                // ================== KID LEVEL SECTION ==================
                _buildSectionTitle('What level is your kid in?'),
                SizedBox(height: 12),
                Row(
                  children: [
                    _buildLevelCard("Preschool"),
                    SizedBox(width: 8),
                    _buildLevelCard("Primary"),
                    SizedBox(width: 6),
                    _buildLevelCard("Secondary"),
                  ],
                ),

                SizedBox(height: 24),

                // ================== CLASS TYPE SECTION ==================
                _buildSectionTitle('Select class type'),
                SizedBox(height: 12),
                Row(
                  children: [
                    _buildTypeCard("Tuition"),
                    SizedBox(width: 8),
                    _buildTypeCard("Enrichment class"),
                  ],
                ),

                SizedBox(height: 24),

                // ================== SUBJECT SECTION ==================
                _buildSectionTitle('What subject you are looking for?'),
                SizedBox(height: 16),
                SimpleCard(
                  controller: parsenttutorRegController.whatSubjectController,
                  hintText: 'Write subjects name',
                ),

                SizedBox(height: 40),

                // ================== SUBMIT BUTTON (Logic Updated) ==================
                Obx(
                  () => CustomSuperButton(
                    text: recommendedController.isLoading.value
                        ? 'Loading...'
                        : 'Submit',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    bgGradient: const LinearGradient(
                      colors: [Color(0xff2563EB), Color(0xff2563EB)],
                    ),
                    onTap: () async {
                      String selectedLevel = controller.selectedCard.value
                          .toLowerCase();
                      String selectedType = card2Controller.selectedCard.value
                          .toLowerCase();
                      String subjects = parsenttutorRegController
                          .whatSubjectController
                          .text
                          .trim();

                      if (selectedLevel.isEmpty ||
                          selectedType.isEmpty ||
                          subjects.isEmpty) {
                        Get.snackbar(
                          "Required",
                          "Please fill all fields",
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white,
                        );
                        return;
                      }

                      parsenttutorRegController
                              .childEducationLevelController
                              .text =
                          selectedLevel;
                      parsenttutorRegController.classTypeController.text =
                          selectedType;

                      await parsenttutorRegController.parentRegistration();

                      await recommendedController.fetchRecommendedClasses(
                        level: selectedLevel,
                        type: selectedType,
                        subjects: subjects,
                      );

                      Get.offAllNamed(AppRoute.homedetels);

                      Future.delayed(const Duration(milliseconds: 500), () {
                        Get.dialog(
                          AllowLocationDialog(),
                          barrierDismissible: false,
                        );
                      });
                    },
                  ),
                ),

                SizedBox(height: 16),

                // ================== SKIP BUTTON ==================
                CustomSuperButton(
                  text: 'Skip',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  borderColor: const Color(0xff2563EB),
                  textGradient: Appgradient.primaryGradient,
                  onTap: () {
                    Get.toNamed(AppRoute.homedetels);
                    Future.delayed(const Duration(milliseconds: 500), () {
                      Get.dialog(
                        AllowLocationDialog(),
                        barrierDismissible: false,
                      );
                    });
                  },
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper Methods
  Widget _buildSectionTitle(String title) => Text(
    title,
    style: TextStyle(
      fontSize: 16,
      color: const Color(0xff2B2B2B),
      fontWeight: FontWeight.bold,
    ),
  );

  Widget _buildLevelCard(String title) => Expanded(
    child: Obx(
      () => CustomCard(
        title: title,
        selected: controller.selectedCard.value == title,
        onTap: () => controller.selectCard(title),
      ),
    ),
  );

  Widget _buildTypeCard(String title) => Expanded(
    child: Obx(
      () => CustomCard(
        title: title,
        selected: card2Controller.selectedCard.value == title,
        onTap: () => card2Controller.selectCard2(title),
      ),
    ),
  );
}
