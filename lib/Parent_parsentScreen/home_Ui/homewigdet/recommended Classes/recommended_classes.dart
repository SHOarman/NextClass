import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../Services/model_class/usershow_model.dart';
import '../../../../core/route/route.dart';

//=========================== Recommended Classes Card ===========================
class Recommendedclasses extends StatefulWidget {
  const Recommendedclasses({super.key, required this.classData, this.distance});

  final ClassFeature classData;
  final String? distance;

  @override
  State<Recommendedclasses> createState() => _RecommendedclassesState();
}

class _RecommendedclassesState extends State<Recommendedclasses> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final properties = widget.classData.properties;
    final tutorDetails = properties.tutorDetails;

    return GestureDetector(
      //=========================== Navigate to Details Page ===========================
      onTap: () {
        Get.toNamed(
          AppRoute.recommendedTeacherDetails,
          arguments: widget.classData,
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //=========================== Image Section ===========================
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: "tutor_${widget.classData.id}",
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16.r),
                      ),
                      child: _buildImage(tutorDetails.profilePicture),
                    ),
                  ),

                  //=========================== Favorite Button ===========================
                  Positioned(
                    top: 10.h,
                    right: 10.w,
                    child: GestureDetector(
                      onTap: () => setState(() => isFavorite = !isFavorite),
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
                        radius: 15.r,
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            //=========================== Details Section ===========================
            Expanded(
              flex: 8,
              child: Padding(
                padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //=========================== Tutor Name ===========================
                    Text(
                      tutorDetails.fullName,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xff1F2937),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    SizedBox(height: 6.h),

                    //=========================== Subject Name ===========================
                    Text(
                      properties.subject,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xff2563EB),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 4.h),

                    //=========================== Level ===========================
                    Text(
                      "Level: ${properties.level}",
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xff6B7280),
                      ),
                    ),

                    SizedBox(height: 8.h),

                    //=========================== Price ===========================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${properties.pricePerHour}/monthly",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff2563EB),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //=========================== Image Builder ===========================
  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty || !url.startsWith('http')) {
      return Container(
        color: const Color(0xffF3F4F6),
        child: Icon(Icons.person, size: 50.sp, color: Colors.grey[400]),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xffF3F4F6),
        child:
        Icon(Icons.broken_image, size: 50.sp, color: Colors.grey[400]),
      ),
    );
  }
}

//=========================== Explore Classes Card ===========================
class Exploerclasses extends StatelessWidget {
  const Exploerclasses({
    super.key,
    required this.selectindex,
    required this.imagepath,
    required this.tutorielname,
    required this.subjectName,
    required this.level,
    required this.amount,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  final int selectindex;
  final String imagepath;
  final String tutorielname;
  final String subjectName;
  final String level;
  final String amount;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //=========================== Image Section ===========================
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius:
                    BorderRadius.vertical(top: Radius.circular(16.r)),
                    child: _buildImage(imagepath),
                  ),

                  //=========================== Favorite Button ===========================
                  Positioned(
                    top: 10.h,
                    right: 10.w,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        radius: 15.r,
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            //=========================== Details Section ===========================
            Expanded(
              flex: 7,
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutorielname,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xff1F2937)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      subjectName,
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xff2563EB),
                          fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      "Level: $level",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xff6B7280)),
                    ),
                    const Spacer(),
                    Text(
                      "\$$amount/mo",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xff1F2937)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //=========================== Image Builder ===========================
  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty || !url.startsWith('http')) {
      return Container(
        color: const Color(0xffF3F4F6),
        child: Icon(Icons.person, size: 50.sp, color: Colors.grey[400]),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xffF3F4F6),
        child:
        Icon(Icons.broken_image, size: 50.sp, color: Colors.grey[400]),
      ),
    );
  }
}

//=========================== Favorite Classes Card ===========================
class LoveReactedClasses extends StatelessWidget {
  const LoveReactedClasses({
    super.key,
    required this.selectindex,
    required this.imagepath,
    required this.tutorielname,
    required this.subjectName,
    required this.classname,
    required this.amount,
    required this.onToggle,
  });

  final int selectindex;
  final String imagepath;
  final String tutorielname;
  final String subjectName;
  final String classname;
  final String amount;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //=========================== Image & Favorite Section ===========================
          Expanded(
            flex: 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(16.r)),
                  child: _buildImage(imagepath),
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: GestureDetector(
                    onTap: onToggle,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.9),
                      radius: 15.r,
                      child: Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          //=========================== Details Section ===========================
          Expanded(
            flex: 6,
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tutorielname,
                    style: TextStyle(
                        fontSize: 15.sp, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subjectName,
                    style: TextStyle(
                        fontSize: 13.sp,
                        color: const Color(0xff2563EB),
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                  ),
                  const Spacer(),
                  Text(
                    "\$$amount/mo",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff1F2937),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //=========================== Image Builder ===========================
  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty || !url.startsWith('http')) {
      return Container(
        color: const Color(0xffF3F4F6),
        child:
        Icon(Icons.person, size: 40.sp, color: Colors.grey),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xffF3F4F6),
        child: const Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }
}
