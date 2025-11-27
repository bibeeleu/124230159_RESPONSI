import 'package:shared_preferences/shared_preferences.dart';
import '../models/restaurant.dart';

class LocalStorage {
  static const String keyRegisteredUsername = 'registered_username';
  static const String keyRegisteredPassword = 'registered_password';
  static const String keyCurrentUsername = 'current_username';
  static const String keyFavorites = 'favorite_restaurants';

  static Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();


  static Future<void> saveRegisteredUser(
      String username, String password) async {
    final prefs = await _prefs;
    await prefs.setString(keyRegisteredUsername, username);
    await prefs.setString(keyRegisteredPassword, password);
  }

  static Future<bool> login(String username, String password) async {
    final prefs = await _prefs;
    final regUser = prefs.getString(keyRegisteredUsername);
    final regPass = prefs.getString(keyRegisteredPassword);
    if (regUser == username && regPass == password) {
      await prefs.setString(keyCurrentUsername, username);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    final prefs = await _prefs;
    await prefs.remove(keyCurrentUsername);
  }

  static Future<String?> getCurrentUsername() async {
    final prefs = await _prefs;
    return prefs.getString(keyCurrentUsername);
  }

  static Future<List<Restaurant>> getFavorites() async {
    final prefs = await _prefs;
    final data = prefs.getString(keyFavorites);
    if (data == null || data.isEmpty) return [];
    return Restaurant.listFromFavoriteString(data);
  }

  static Future<void> _saveFavorites(List<Restaurant> list) async {
    final prefs = await _prefs;
    final data = Restaurant.listToFavoriteString(list);
    await prefs.setString(keyFavorites, data);
  }

  static Future<bool> isFavorite(String id) async {
    final list = await getFavorites();
    return list.any((element) => element.id == id);
  }

  static Future<void> addFavorite(Restaurant restaurant) async {
    final list = await getFavorites();
    if (list.any((element) => element.id == restaurant.id)) return;
    list.add(restaurant);
    await _saveFavorites(list);
  }

  static Future<void> removeFavorite(String id) async {
    final list = await getFavorites();
    list.removeWhere((element) => element.id == id);
    await _saveFavorites(list);
  }
}