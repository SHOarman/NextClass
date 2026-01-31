import 'package:first_project/teacher_presentScreen/cleses/classes_tab.dart';
import 'package:flutter/material.dart';

import '../techerall_widget/nav_button/nav_button.dart';

class Cleses extends StatefulWidget {
  const Cleses({super.key});

  @override
  State<Cleses> createState() => _ClesesState();
}

class _ClesesState extends State<Cleses> {
  int currentTabIndex = 0; // 0 = Active, 1 = Inactive

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const NavButton2(selectIndex: 2),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),

            /// 🔹 TITLE
            Text(
              currentTabIndex == 0 ? 'Listings' : 'List of Classes',
              style: const TextStyle(
                color: Color(0xff2B2B2B),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            /// 🔹 SUBTITLE
            Text(
              currentTabIndex == 0
                  ? 'You can manage your listings here'
                  : 'You can manage your all classes from here',
              style: const TextStyle(
                color: Color(0xff888888),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 40),

            /// 🔹 TAB VIEW
            Expanded(
              child: Classestab(
                onTabChange: (index) {
                  setState(() {
                    currentTabIndex = index;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}