import 'package:flutter/material.dart';
import '../../data/repositories/storage_service.dart';
import '../../data/models/place_model.dart';
import 'story_screen.dart';

class ArchivesScreen extends StatefulWidget {
  const ArchivesScreen({super.key});

  @override
  State<ArchivesScreen> createState() => _ArchivesScreenState();
}

class _ArchivesScreenState extends State<ArchivesScreen> {
  List<PlaceModel> savedPlaces = [];

  @override
  void initState() {
    super.initState();
    _loadArchives();
  }

  Future<void> _loadArchives() async {
    final places = await StorageService().getSavedPlaces();
    setState(() {
      savedPlaces = places;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offline Archives')),
      body: savedPlaces.isEmpty
          ? const Center(
              child: Text(
                'No saved stories yet.\nExplore the map to find heritage sites!', 
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16)
              )
            )
          : ListView.builder(
              itemCount: savedPlaces.length,
              itemBuilder: (context, index) {
                final place = savedPlaces[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.grey[800],
                    backgroundImage: NetworkImage(
                      place.imageUrl.isNotEmpty 
                          ? place.imageUrl 
                          : 'https://images.unsplash.com/photo-1549893072-4bc678117f45?q=80&w=200&auto=format&fit=crop',
                    ),
                  ),
                  title: Text(place.title, style: const TextStyle(fontFamily: 'Georgia', fontSize: 18, color: Colors.white)),
                  subtitle: Text("Available Offline", style: TextStyle(color: Theme.of(context).primaryColor)),
                  trailing: const Icon(Icons.download_done, color: Colors.green),
                  onTap: () {
                    // Clicking a saved place opens the Story Screen just like the Home Screen!
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StoryScreen(
                          title: place.title,
                          description: place.description,
                          imageUrl: place.imageUrl,
                        ),
                      ),
                    ).then((_) => _loadArchives()); // Refresh list when returning just in case
                  },
                );
              },
            ),
    );
  }
}