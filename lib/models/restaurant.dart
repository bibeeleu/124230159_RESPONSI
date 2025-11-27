import 'dart:convert';

class Restaurant {
  final String id;
  final String name;
  final String description;
  final String pictureId;
  final String city;
  final double rating;

  
  final String? address;
  final List<String>? categories;
  final Menus? menus;
  final List<CustomerReview>? customerReviews;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.pictureId,
    required this.city,
    required this.rating,
    this.address,
    this.categories,
    this.menus,
    this.customerReviews,
  });

  factory Restaurant.fromListJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      pictureId: json['pictureId'],
      city: json['city'],
      rating: (json['rating'] as num).toDouble(),
    );
  }

  factory Restaurant.fromDetailJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      pictureId: json['pictureId'],
      city: json['city'],
      rating: (json['rating'] as num).toDouble(),
      address: json['address'] ?? '',
      categories: (json['categories'] as List?)
              ?.map((e) => e['name'] as String)
              .toList() ??
          [],
      menus:
          json['menus'] != null ? Menus.fromJson(json['menus']) : null,
      customerReviews: (json['customerReviews'] as List?)
              ?.map((e) => CustomerReview.fromJson(e))
              .toList() ??
          [],
    );
  }
  
  Map<String, dynamic> toFavoriteJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'pictureId': pictureId,
      'city': city,
      'rating': rating,
    };
  }

  factory Restaurant.fromFavoriteJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      pictureId: json['pictureId'],
      city: json['city'],
      rating: (json['rating'] as num).toDouble(),
    );
  }

  static List<Restaurant> listFromFavoriteString(String data) {
    final List decoded = jsonDecode(data);
    return decoded
        .map((e) => Restaurant.fromFavoriteJson(e))
        .toList();
  }

  static String listToFavoriteString(List<Restaurant> restaurants) {
    return jsonEncode(
      restaurants.map((e) => e.toFavoriteJson()).toList(),
    );
  }
}

class Menus {
  final List<String> foods;
  final List<String> drinks;

  Menus({required this.foods, required this.drinks});

  factory Menus.fromJson(Map<String, dynamic> json) {
    return Menus(
      foods: (json['foods'] as List?)
              ?.map((e) => e['name'] as String)
              .toList() ??
          [],
      drinks: (json['drinks'] as List?)
              ?.map((e) => e['name'] as String)
              .toList() ??
          [],
    );
  }
}

class CustomerReview {
  final String name;
  final String review;
  final String date;

  CustomerReview({
    required this.name,
    required this.review,
    required this.date,
  });

  factory CustomerReview.fromJson(Map<String, dynamic> json) {
    return CustomerReview(
      name: json['name'] ?? '',
      review: json['review'] ?? '',
      date: json['date'] ?? '',
    );
  }
}
