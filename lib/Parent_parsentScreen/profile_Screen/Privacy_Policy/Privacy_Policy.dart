// ignore_for_file: file_names
import 'package:first_project/Parent_parsentScreen/widget/back_slash/back_slash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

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

              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: BackSlashButton(onTap: () {
                  Get.back();
                }),
              ),
              Row(
                children: [
                  const SizedBox(height: 30),
                  SvgPicture.asset('assets/icon/terms-conditions_10703108 1.svg'),
                  const SizedBox(width: 10),
                  const Text(
                    'Privacy Policy',
                    style: TextStyle(
                      color: Color(0xff2B2B2B),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text('Updated July 17, 2025'),
              ),
              const SizedBox(height: 20),
              const Text(
                '1 . Introduction',
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lorem ipsum dolor sit amet consectetur. Volutpat purus nunc tellus lorem adipiscing. Convallis at mi dictumst nulla amet. Ipsum consequat vel donec ut amet ante semper. Amet tempus tellus aliquam volutpat enim dolor tristique.',
                style: TextStyle(fontSize: 14, color: Color(0xffA4A4A4)),
              ),

              const SizedBox(height: 24),
              const Text(
                '2 . Information We Collect',
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lorem ipsum dolor sit amet consectetur. Volutpat purus nunc tellus lorem adipiscing. Convallis at mi dictumst nulla amet. Ipsum consequat vel donec ut amet ante semper. Amet tempus tellus aliquam volutpat enim dolor tristique.',
                style: TextStyle(fontSize: 14, color: Color(0xffA4A4A4)),
              ),

              const SizedBox(height: 24),
              const Text(
                '3 . Data Security',
                style: TextStyle(color: Color(0xff2B2B2B), fontSize: 16),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lorem ipsum dolor sit amet consectetur. Volutpat purus nunc tellus lorem adipiscing. Convallis at mi dictumst nulla amet. Ipsum consequat vel donec ut amet ante semper. Amet tempus tellus aliquam volutpat enim dolor tristique.',
                style: TextStyle(fontSize: 14, color: Color(0xffA4A4A4)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}