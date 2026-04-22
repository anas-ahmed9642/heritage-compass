import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import '../models/place_model.dart';

class WikiApiService {
  Future<List<PlaceModel>> fetchNearbyPlaces() async {
    // Default fallback coordinates (Central Karachi) to prevent empty UI if permission is denied
    double lat = 24.8607;
    double lon = 67.0011;

    try {
      // 1. Check if location services are turned on
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      
      if (serviceEnabled) {
        // 2. Check and request permissions
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        
        // 3. If granted, grab the actual physical coordinates
        if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
          Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
            timeLimit: const Duration(seconds: 5),

          );
          lat = position.latitude;
          lon = position.longitude;
        }
      }
    } catch (e) {
      // If the geolocator fails for any reason, we just swallow the error 
      // and let the app use the fallback coordinates to keep the UI beautiful.
      print("Location fetch failed, using default coordinates.");
    }

    // 4. Inject the dynamic coordinates into the Wikipedia API
    final String liveUrl = 
        "https://en.wikipedia.org/w/api.php?action=query&generator=geosearch&ggscoord=$lat|$lon&ggsradius=5000&ggslimit=10&prop=pageimages|extracts&exintro=1&explaintext=1&pithumbsize=400&format=json&origin=*";

    try {
      final response = await http.get(Uri.parse(liveUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // If Wikipedia finds absolutely nothing in that area, return an empty list
        if (!data['query'].containsKey('pages')) return []; 
        
        final Map<String, dynamic> pages = data['query']['pages'];
        return pages.values.map((page) => PlaceModel.fromJson(page)).toList();
      } else {
        throw Exception('Failed to load heritage sites');
      }
    } catch (e) {
      throw Exception('Network error: Check your connection.');
    }
  }
}