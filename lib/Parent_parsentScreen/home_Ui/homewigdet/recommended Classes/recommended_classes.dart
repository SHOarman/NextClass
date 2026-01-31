import 'package:flutter/material.dart';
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
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
                  Hero(
                    tag: "tutor_${widget.classData.id}",
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: _buildImage(tutorDetails.profilePicture),
                    ),
                  ),

                  //=========================== Favorite Button ===========================
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () => setState(() => isFavorite = !isFavorite),
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        radius: 15,
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 18,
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
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //=========================== Tutor Name ===========================
                    Text(
                      tutorDetails.fullName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1F2937),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 6),

                    //=========================== Subject Name ===========================
                    Text(
                      properties.subject,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xff2563EB),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 4),

                    //=========================== Level ===========================
                    Text(
                      "Level: ${properties.level}",
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xff6B7280),
                      ),
                    ),

                    const SizedBox(height: 8),

                    //=========================== Price ===========================
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${properties.pricePerHour}/monthly",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff2563EB),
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
        child: Icon(Icons.person, size: 50, color: Colors.grey[400]),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xffF3F4F6),
        child:
        Icon(Icons.broken_image, size: 50, color: Colors.grey[400]),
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
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
                    const BorderRadius.vertical(top: Radius.circular(16)),
                    child: _buildImage(imagepath),
                  ),

                  //=========================== Favorite Button ===========================
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        radius: 15,
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 18,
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
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutorielname,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1F2937)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subjectName,
                      style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xff2563EB),
                          fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Level: $level",
                      style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xff6B7280)),
                    ),
                    const Spacer(),
                    Text(
                      "\$$amount/mo",
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1F2937)),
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
        child: Icon(Icons.person, size: 50, color: Colors.grey[400]),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xffF3F4F6),
        child:
        Icon(Icons.broken_image, size: 50, color: Colors.grey[400]),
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
    this.onTap,
  });

  final int selectindex;
  final String imagepath;
  final String tutorielname;
  final String subjectName;
  final String classname;
  final String amount;
  final VoidCallback onToggle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // কার্ডে ক্লিক করলে ডিটেইলস পেজে যাওয়ার জন্য
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
                    const BorderRadius.vertical(top: Radius.circular(16)),
                    child: _buildImage(imagepath),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: onToggle, // ফেভারিট থেকে রিমুভ করার জন্য
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        radius: 15,
                        child: const Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 18,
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
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutorielname,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subjectName,
                      style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xff2563EB),
                          fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    // আপনি চাইলে এখানে classname (যেমন: 'Active Class') দেখাতে পারেন
                    Text(
                      "\$$amount/hr", // আপনার ডাটা অনুযায়ী /mo বা /hr দিন
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff1F2937),
                      ),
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
    // যদি URL খালি থাকে বা ভুল থাকে তবে ডিফল্ট আইকন দেখাবে
    if (url == null || url.isEmpty) {
      return Container(
        color: const Color(0xffF3F4F6),
        child: const Icon(Icons.person, size: 40, color: Colors.grey),
      );
    }

    // আপনার সার্ভার যদি শুধুমাত্র ইমেজ পাথ পাঠায় (যেমন: /media/profile.jpg),
    // তবে সামনে Base URL যোগ করতে হতে পারে।
    final String fullUrl = url.startsWith('http') ? url : "http://YOUR_BASE_URL$url";

    return Image.network(
      fullUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xffF3F4F6),
        child: const Icon(Icons.broken_image, color: Colors.grey),
      ),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: const Color(0xffF3F4F6),
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
    );
  }
}