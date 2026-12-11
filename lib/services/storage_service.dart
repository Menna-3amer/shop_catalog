import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/models/user.dart';

class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const String _onboardingKey = 'onboarding_done';
  static const String _userKey = 'user';
  static const String _darkModeKey = 'is_dark_mode';
  static const String _favoritesKey = 'favorite_products';

  bool get isOnboardingDone => _prefs.getBool(_onboardingKey) ?? false;

  bool? get isDarkMode => _prefs.getBool(_darkModeKey);

  User? get user {
    final raw = _prefs.getString(_userKey);
    if (raw == null) return null;
    try {
      return User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> setOnboardingDone() => _prefs.setBool(_onboardingKey, true);

  Future<void> saveUser(User user) {
    return _prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  Future<void> clearUser() => _prefs.remove(_userKey);

  Future<void> saveDarkMode({required bool value}) {
    return _prefs.setBool(_darkModeKey, value);
  }

  List<Product> loadFavorites() {
    final raw = _prefs.getStringList(_favoritesKey) ?? const <String>[];
    final products = <Product>[];

    for (final item in raw) {
      try {
        products.add(Product.fromJson(jsonDecode(item) as Map<String, dynamic>));
      } catch (_) {
        continue;
      }
    }
    return products;
  }

  Future<void> saveFavorites(List<Product> products) {
    final encoded = products.map((p) => jsonEncode(p.toJson())).toList();
    return _prefs.setStringList(_favoritesKey, encoded);
  }
}
