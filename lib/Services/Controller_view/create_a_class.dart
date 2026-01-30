import 'dart:convert';
import 'package:get/get.dart';

import '../../teacher_presentScreen/create_newclasses/class_provider.dart';
import '../model_class/model_class.dart'; // Ensure this import path is correct

class ClassesController extends GetxController {
  final ClassProvider provider = ClassProvider();

  var isLoading = false.obs;


  RxList<ListingFeature> activeList = <ListingFeature>[].obs;
  RxList<ListingFeature> inactiveList = <ListingFeature>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMySpecificClasses();
  }

  void fetchMySpecificClasses() async {
    isLoading.value = true;



    try {

      final response = await provider.getMyClasses();

      if (response.statusCode == 200) {
        // 3. Decode the Response Body
        // Handle cases where the body might be a String or a Map
        dynamic decodedData;
        if (response.body is String) {
          decodedData = jsonDecode(response.body);
        } else {
          decodedData = response.body;
        }

        final responseModel = ListingResponse.fromJson(decodedData);

        // Check if the list of features (classes) is not null
        if (responseModel.results?.features != null) {
          List<ListingFeature> allData = responseModel.results!.features!;

          // ================= Filtering Logic =================


          var approved = allData.where((item) {
            return item.properties?.status?.toLowerCase() == 'approved';
          }).toList();


          var pendingOrrejected = allData.where((item) {
            String status = item.properties?.status?.toLowerCase() ?? '';
            return status == 'pending' || status == 'rejected';
          }).toList();

          activeList.assignAll(approved);
          inactiveList.assignAll(pendingOrrejected);


        }
      } else {
        // print("❌ API Error: ${response.statusCode}");
      }
    } catch (e) {
      // print("❌ Critical Error: $e");
    } finally {
      // 8. Stop the loading indicator
      isLoading.value = false;
    }
  }
}


