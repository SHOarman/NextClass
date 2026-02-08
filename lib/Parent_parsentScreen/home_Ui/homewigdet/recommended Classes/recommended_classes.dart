import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../Services/Controller_view/favorite_controller.dart';
import '../../../../Services/model_class/usershow_model.dart';
import '../../../../core/route/route.dart';

//=========================== Recommended Classes Card ===========================

class Recommendedclasses extends StatelessWidget {
  const Recommendedclasses({
    super.key,
    required this.classData,
    this.distance,
    this.heroTag,
  });

  final ClassFeature classData;
  final String? distance;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final FavoriteController favController = Get.find<FavoriteController>();

    final properties = classData.properties;
    final tutorDetails = properties.tutorDetails;

    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoute.recommendedTeacherDetails, arguments: {
          'data': classData,
          'heroTag': heroTag ?? "tutor_${classData.id}",
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: heroTag ?? "tutor_${classData.id}",
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: _buildImage(tutorDetails.profilePicture),
                    ),
                  ),

                  //===========================  Favorite Button ===========================
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Obx(() {
                      bool isFav = favController.isFavorite(classData.id);

                      return GestureDetector(
                        onTap: () {
                          favController.toggleFavourite(classData);
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withValues(alpha: 0.9),
                          radius: 15,
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : Colors.grey,
                            size: 18,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 8,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    Text(
                      properties.subject,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xff2563EB),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Level: ${properties.level}",
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xff6B7280),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "\$${properties.pricePerHour}/mo",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff2563EB),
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

  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty || !url.startsWith('http')) {
      return Container(
        color: const Color(0xffF3F4F6),
        child: Icon(Icons.person, size: 50, color: Colors.grey[400]),
      );
    }
    return Image.network(url, fit: BoxFit.cover);
  }
}

class Exploerclasses extends StatelessWidget {
  const Exploerclasses({
    super.key,
    required this.selectindex,
    required this.imagepath,
    required this.tutorielname,
    required this.subjectName,
    required this.level,
    required this.amount,
    required this.tutorId,
    this.isFavorite = false,
    required this.onFavoriteTap,
    this.onTap,
    this.heroTag,
  });

  final int selectindex;
  final String imagepath;
  final String tutorielname;
  final String subjectName;
  final String level;
  final String amount;
  final int tutorId;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;
  final String? heroTag;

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
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: heroTag ?? "explorer_$tutorId",
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: _buildImage(imagepath),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: onFavoriteTap,
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
                        radius: 15,
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Details Section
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
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subjectName,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Level: $level",
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const Spacer(),
                    Text(
                      "\$$amount/mo",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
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

  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty || !url.startsWith('http')) {
      return Container(
        color: const Color(0xffF3F4F6),
        child: const Icon(Icons.person, size: 50, color: Colors.grey),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        color: const Color(0xffF3F4F6),
        child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
      ),
    );
  }
}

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
    this.heroTag,
  });

  final int selectindex;
  final String imagepath;
  final String tutorielname;
  final String subjectName;
  final String classname;
  final String amount;
  final VoidCallback onToggle;
  final VoidCallback? onTap;
  final String? heroTag;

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
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: heroTag ?? "love_$tutorielname",
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: _buildImage(imagepath),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: onToggle,
                      child: CircleAvatar(
                        backgroundColor: Colors.white.withValues(alpha: 0.9),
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
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subjectName,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xff2563EB),
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      "\$$amount/hr",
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

  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty) {
      return Container(
        color: const Color(0xffF3F4F6),
        child: const Icon(Icons.person, size: 40, color: Colors.grey),
      );
    }

    final String fullUrl = url.startsWith('http')
        ? url
        : "http://YOUR_BASE_URL$url";

    return Image.network(
      fullUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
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
