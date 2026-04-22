import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/place_model.dart';

class StorageService {
  static const String _key = 'saved_archives';

  // Save a place to offline storage
  Future<void> savePlace(PlaceModel place) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> savedList = prefs.getStringList(_key) ?? [];

    String placeString = json.encode(place.toLocalJson());

    // Prevent duplicates from being saved
    if (!savedList.contains(placeString)) {
      savedList.add(placeString);
      await prefs.setStringList(_key, savedList);
    }
  }

  // Retrieve places from offline storage
  Future<List<PlaceModel>> getSavedPlaces() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> savedList = prefs.getStringList(_key) ?? [];

    return savedList.map((item) {
      return PlaceModel.fromLocalJson(json.decode(item));
    }).toList();
  }
}