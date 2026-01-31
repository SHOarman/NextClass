

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:first_project/Services/api_Services/api_services.dart';

class ClassProvider extends GetConnect {
  @override
  void onInit() {
    //====================== Base URL & Timeout Setup ========================
    httpClient.baseUrl = ApiServices.baseUrl;
    httpClient.timeout = const Duration(seconds: 30);
  }

  //====================== Create Class (POST) ========================
  Future<Response> createClass(Map<String, dynamic> body) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    return post(ApiServices.createClass, body, headers: headers);
  }

  //====================== Get My Listings ========================
  Future<Response> getMyClasses() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    return get(ApiServices.techerallclasses, headers: headers);
  }

  //====================== Get Class Summary ========================
  Future<Response> getClassSummary() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    return get(ApiServices.classSummary, headers: headers);
  }

  //====================== Get All Bookings ========================
  Future<Response> getAllBookings() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    return get(ApiServices.bookings, headers: headers);

  }


  //====================== Get Nearby Classes ========================
  // Future<Response> getNearbyClasses(
  //   double lat,
  //   double lng,
  //   double radius,
  // ) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   String? token = prefs.getString('token');
  //
  //   var headers = {
  //     'Content-Type': 'application/json',
  //     'accept': 'application/json',
  //     'Authorization': 'Bearer $token',
  //   };
  //
  //   // Prepare Query Parameters (adds ?lat=x&lng=y&radius=z to URL)
  //   Map<String, dynamic> query = {
  //     "lat": lat.toString(),
  //     "lng": lng.toString(),
  //     "radius": radius.toString(),
  //   };
  //
  //   // print("🚀 Requesting URL: ${ApiServices.teachersListLocationsWise} with params: $query");
  //
  //   return get(
  //     ApiServices.parentApprovedClasses,
  //     headers: headers,
  //     query: query,
  //   );
  // }
}


