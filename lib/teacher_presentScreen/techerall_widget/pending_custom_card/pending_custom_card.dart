// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import '../../home_ui/home_controller.dart';
//
// class Pendingcustomcard extends StatelessWidget {
//   const Pendingcustomcard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final HomeController controller = Get.put(HomeController());
//
//     return Container(
//       height: 95.h,
//       width: 1.sw,
//       margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//       decoration: BoxDecoration(
//         color: const Color(0xffB67EFF).withValues(alpha: 0.1),
//         borderRadius: BorderRadius.circular(15.r),
//         border: Border.all(
//           color: const Color(0xffB67EFF).withValues(alpha: 0.2),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.02),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           // শিরোনাম
//           Positioned(
//             top: 18.h,
//             left: 20.w,
//             child: Text(
//               'Pending request',
//               style: TextStyle(
//                 color: const Color(0xff888888),
//                 fontWeight: FontWeight.w600,
//                 fontSize: 15.sp,
//               ),
//             ),
//           ),
//
//           Positioned(
//             bottom: 15.h,
//             left: 20.w,
//             child: Obx(
//               () => Text(
//                 '${controller.pendingRequestCount.value}',
//                 style: TextStyle(
//                   color: const Color(0xff2B2B2B),
//                   fontSize: 28.sp,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//
//           Positioned(
//             right: 20.w,
//             top: 0,
//             bottom: 0,
//             child: Center(
//               child: Container(
//                 height: 55.h,
//                 width: 55.w,
//                 decoration: const BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: Colors.white,
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(14.r),
//                   child: SvgPicture.asset(
//                     'assets/icon/pending.svg',
//                     placeholderBuilder: (context) =>
//                         const CircularProgressIndicator(strokeWidth: 2),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../home_ui/home_controller.dart';

class Pendingcustomcard extends StatelessWidget {
  const Pendingcustomcard({super.key});

  @override
  Widget build(BuildContext context) {
    // 💡 Get.put এর বদলে Get.find ব্যবহার করুন যাতে আগের তৈরি হওয়া কন্ট্রোলারটিই পায়
    // যদি HomeController আগে কোথাও তৈরি না হয়ে থাকে, তবে শুধু প্রথমবার Get.put করবেন
    final HomeController controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return Container(
      height: 95.h,
      width: 1.sw,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: const Color(0xffB67EFF).withOpacity(0.1), // withValues এর বদলে withOpacity বেশি নিরাপদ
        borderRadius: BorderRadius.circular(15.r),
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
            top: 18.h,
            left: 20.w,
            child: Text(
              'Pending request',
              style: TextStyle(
                color: const Color(0xff888888),
                fontWeight: FontWeight.w600,
                fontSize: 15.sp,
              ),
            ),
          ),

          Positioned(
            bottom: 15.h,
            left: 20.w,
            child: Obx(
                  () {
                if (controller.isLoading.value) {
                  return SizedBox(
                    height: 20.h,
                    width: 20.h,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  );
                }
                return Text(
                  '${controller.pendingRequestCount.value}',
                  style: TextStyle(
                    color: const Color(0xff2B2B2B),
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),

          Positioned(
            right: 20.w,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                height: 55.h,
                width: 55.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.all(14.r),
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