import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

// New imports for saving offline
import '../../data/models/place_model.dart';
import '../../data/repositories/storage_service.dart';

class StoryScreen extends StatefulWidget {
  final String title;
  final String description;
  final String imageUrl;

  const StoryScreen({
    super.key, 
    required this.title, 
    required this.description,
    required this.imageUrl,
  });

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final FlutterTts flutterTts = FlutterTts();
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() {
    flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          isPlaying = false;
        });
      }
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  Future<void> _toggleAudio() async {
    if (isPlaying) {
      await flutterTts.stop();
      setState(() {
        isPlaying = false;
      });
    } else {
      setState(() {
        isPlaying = true;
      });
      await flutterTts.setSpeechRate(0.45);
      await flutterTts.setPitch(0.9);
      await flutterTts.speak(widget.description);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            
            // NEW: The Bookmark Save Button
            actions: [
              IconButton(
                icon: const Icon(Icons.bookmark_add, color: Colors.white, size: 28),
                onPressed: () async {
                  final placeToSave = PlaceModel(
                    title: widget.title, 
                    description: widget.description, 
                    imageUrl: widget.imageUrl
                  );
                  
                  await StorageService().savePlace(placeToSave);
                  
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Saved to Archives! Available offline.'),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
              )
            ],
            
            flexibleSpace: FlexibleSpaceBar(
              title: Text(widget.title, style: const TextStyle(fontFamily: 'Georgia')),
              background: widget.imageUrl.isNotEmpty 
                  ? Image.network(
                      widget.imageUrl, 
                      fit: BoxFit.cover, 
                      color: Colors.black54, 
                      colorBlendMode: BlendMode.darken
                    )
                  : Image.network(
                      'https://images.unsplash.com/photo-1549893072-4bc678117f45?q=80&w=800&auto=format&fit=crop', 
                      fit: BoxFit.cover, 
                      color: Colors.black54, 
                      colorBlendMode: BlendMode.darken
                    ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0, bottom: 100.0),
              child: Text(
                widget.description, 
                style: const TextStyle(fontSize: 18, height: 1.6, color: Color(0xFFD0D0D0))
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: isPlaying ? Colors.red[800] : Theme.of(context).primaryColor,
        onPressed: _toggleAudio,
        icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow, color: isPlaying ? Colors.white : Colors.black),
        label: Text(
          isPlaying ? 'Stop Audio' : 'Play Story', 
          style: TextStyle(color: isPlaying ? Colors.white : Colors.black, fontWeight: FontWeight.bold)
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}