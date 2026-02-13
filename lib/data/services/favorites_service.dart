import 'package:flutter/material.dart';

class FavoritesService extends ChangeNotifier {
  static final FavoritesService _instance = FavoritesService._internal();
  factory FavoritesService() => _instance;
  FavoritesService._internal();

  final Set<String> _favoriteIds = {};

  bool isFavorite(String parkingId) => _favoriteIds.contains(parkingId);

  void toggleFavorite(String parkingId) {
    if (_favoriteIds.contains(parkingId)) {
      _favoriteIds.remove(parkingId);
    } else {
      _favoriteIds.add(parkingId);
    }
    notifyListeners();
  }

  int get count => _favoriteIds.length;

  List<String> get favoriteIds => _favoriteIds.toList();
}
