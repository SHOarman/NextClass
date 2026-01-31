class FavoriteResponseModel {
  final List<FavoriteItem>? results;

  FavoriteResponseModel({this.results});

  factory FavoriteResponseModel.fromJson(Map<String, dynamic> json) {
    // API রেসপন্সে যদি 'results' সরাসরি লিস্ট হয় অথবা ম্যাপের ভেতর 'features' থাকে
    var resultsData = json['results'];
    List? finalDataList;

    if (resultsData is List) {
      finalDataList = resultsData;
    } else if (resultsData is Map && resultsData['features'] is List) {
      finalDataList = resultsData['features'];
    }

    return FavoriteResponseModel(
      results: finalDataList != null
          ? finalDataList.map((i) => FavoriteItem.fromJson(i)).toList()
          : [],
    );
  }
}

class FavoriteItem {
  final int id;
  final String tutorName;
  final String profilePicture;
  final FavoriteProperties properties;

  FavoriteItem({
    required this.id,
    required this.tutorName,
    required this.profilePicture,
    required this.properties,
  });

  factory FavoriteItem.fromJson(Map<String, dynamic> json) {
    var props = json['properties'] ?? {};
    var tutor = props['tutor_details'] ?? {};

    return FavoriteItem(
      // 💡 ID যদি String আসে তবে সেটিকে int এ কনভার্ট করবে (আপনার এররটি এখানে ছিল)
      id: json['id'] is String ? int.tryParse(json['id']) ?? 0 : (json['id'] ?? 0),
      tutorName: tutor['full_name'] ?? "Unknown Tutor",
      profilePicture: tutor['profile_picture'] ?? "",
      properties: FavoriteProperties.fromJson(props),
    );
  }
}

class FavoriteProperties {
  final String subject;
  final String level;
  final String price;

  FavoriteProperties({
    required this.subject,
    required this.level,
    required this.price,
  });

  factory FavoriteProperties.fromJson(Map<String, dynamic> json) {
    return FavoriteProperties(
      subject: json['subject'] ?? "N/A",
      level: json['level'] ?? "N/A",
      // 💡 প্রাইজ যদি Number আসে তবে সেটিকে String এ কনভার্ট করবে
      price: json['price_per_hour']?.toString() ?? "0",
    );
  }
}