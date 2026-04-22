import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Widget imports
import '../widgets/pulsing_radar.dart';
import 'story_screen.dart';

// BLoC imports
import '../../logic/explore_bloc/explore_bloc.dart';
import '../../logic/explore_bloc/explore_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Heritage')),
      body: Column(
        children: [
          // Top Half: The Pulsing Radar Area
          Expanded(
            flex: 2,
            child: const Center(
              child: PulsingRadar(),
            ),
          ),
          
          // Bottom Half: The Dynamic List Sheet with BLoC
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.only(top: 16),
              decoration: const BoxDecoration(
                color: Color(0xFF161616),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: BlocBuilder<ExploreBloc, ExploreState>(
                builder: (context, state) {
                  // 1. Loading State
                  if (state is ExploreLoading || state is ExploreInitial) {
                    return const Center(
                      child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
                    );
                  } 
                  // 2. Error State
                  else if (state is ExploreError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Text(
                          state.message, 
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.redAccent, fontSize: 16),
                        ),
                      ),
                    );
                  } 
                  // 3. Success / Loaded State
                  else if (state is ExploreLoaded) {
                    final places = state.places;
                    
                    return ListView.builder(
                      itemCount: places.length,
                      itemBuilder: (context, index) {
                        final place = places[index];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                          
                          // Display Wiki image if available, otherwise show the sleek architectural fallback
                          leading: CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.grey[800],
                            backgroundImage: NetworkImage(
                              place.imageUrl.isNotEmpty 
                                  ? place.imageUrl 
                                  : 'https://images.unsplash.com/photo-1549893072-4bc678117f45?q=80&w=200&auto=format&fit=crop',
                            ),
                          ),
                          
                          title: Text(
                            place.title,
                            style: const TextStyle(fontFamily: 'Georgia', fontSize: 18, color: Colors.white),
                          ),
                          subtitle: Text(
                            "Tap to explore history",
                            style: TextStyle(color: Theme.of(context).primaryColor),
                          ),
                          trailing: const Icon(Icons.chevron_right, color: Colors.white54),
                          
                          // Navigate to the StoryScreen, passing ALL the live data over
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => StoryScreen(
                                  title: place.title,
                                  description: place.description,
                                  imageUrl: place.imageUrl, // Successfully passed!
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  }
                  
                  // Fallback empty state
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}