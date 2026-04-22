class PlaceModel {
  final String title;
  final String description;
  final String imageUrl;

  PlaceModel({
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  // 1. Reads the messy JSON directly from the Wikipedia API
  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      title: json['title'] ?? 'Unknown Location',
      description: json['extract'] ?? 'No historical data available.',
      imageUrl: json.containsKey('thumbnail') ? json['thumbnail']['source'] : '',
    );
  }

  // 2. NEW: Converts our clean data into a format we can save offline
  Map<String, dynamic> toLocalJson() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
    };
  }

  // 3. NEW: Reads the saved data back from offline storage
  factory PlaceModel.fromLocalJson(Map<String, dynamic> json) {
    return PlaceModel(
      title: json['title'],
      description: json['description'],
      imageUrl: json['imageUrl'],
    );
  }
}