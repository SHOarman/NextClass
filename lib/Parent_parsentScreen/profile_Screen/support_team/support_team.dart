import 'package:first_project/Parent_parsentScreen/widget/custom_textfield/custom_textfield.dart';
import 'package:first_project/Parent_parsentScreen/widget/custom_button/custom_button.dart';
import 'package:first_project/unity/string_static/strig_static/static_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../unity/app_colors/app_gradient.dart';
import '../../widget/back_slash/back_slash.dart';

class SupportTeam extends StatelessWidget {
  const SupportTeam({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 100),
              BackSlashButton(
                onTap: () {
                  Get.back();
                },
              ),
              const SizedBox(height: 40),
              const Text(
                Staticstring.email,
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),
              const SizedBox(height: 12),
              SimpleCard(
                controller: TextEditingController(),
                hintText: 'Enter your email...',
              ),

              const SizedBox(height: 24),
              const Text(
                'Supported issue',
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),

              const SizedBox(height: 12),
              Customdetesl(
                controller: TextEditingController(),
                hintText: 'Enter your issue...',
              ),
              const SizedBox(height: 80),

              CustomSuperButton(
                text: 'Send',
                fontSize: 20,
                onTap: () {
                  Get.back();
                },
                bgGradient: Appgradient.primaryGradient,
              ),
            ],
          ),
        ),
      ),
    );
  }
}