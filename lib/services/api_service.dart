import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/restaurant.dart';

class ApiService {
  static const String baseUrl = "https://restaurant-api.dicoding.dev";
  static const String imageBaseUrl = "$baseUrl/images/medium/";


  Future<List<Restaurant>> getRestaurantList() async {
    final response = await http.get(Uri.parse("$baseUrl/list"));

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      final List restaurants = jsonBody["restaurants"];
      return restaurants
          .map((data) => Restaurant.fromListJson(data))
          .toList();
    } else {
      throw Exception("Gagal mengambil data list restaurant");
    }
  }

  
  Future<Restaurant> getRestaurantDetail(String id) async {
    final response = await http.get(Uri.parse("$baseUrl/detail/$id"));

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      final detail = jsonBody["restaurant"];
      return Restaurant.fromDetailJson(detail);
    } else {
      throw Exception("Gagal mengambil data detail restaurant");
    }
  }


  Future<List<Restaurant>> searchRestaurants(String query) async {
    final response = await http.get(Uri.parse("$baseUrl/search?q=$query"));

    if (response.statusCode == 200) {
      final jsonBody = jsonDecode(response.body);
      final List restaurants = jsonBody["restaurants"];
      return restaurants
          .map((data) => Restaurant.fromListJson(data))
          .toList();
    } else {
      throw Exception("Gagal mencari restaurant");
    }
  }
}
