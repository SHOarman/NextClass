import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../home_ui/home_controller.dart';

class Pendingcustomcard extends StatelessWidget {
  const Pendingcustomcard({super.key});

  @override
  Widget build(BuildContext context) {

    final HomeController controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return Container(
      height: 95,
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffB67EFF).withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xffB67EFF).withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // শিরোনাম
          Positioned(
            top: 18,
            left: 20,
            child: const Text(
              'Pending request',
              style: TextStyle(
                color: Color(0xff888888),
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ),

          Positioned(
            bottom: 15,
            left: 20,
            child: Obx(
                  () {
                if (controller.isLoading.value) {
                  return const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                }
                return Text(
                  '${controller.pendingRequestCount.value}',
                  style: const TextStyle(
                    color: Color(0xff2B2B2B),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),

          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                height: 55,
                width: 55,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: SvgPicture.asset(
                    'assets/icon/pending.svg',
                    placeholderBuilder: (context) =>
                    const CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}