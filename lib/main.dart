import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Your custom folder imports
import 'data/repositories/wiki_api_service.dart';
import 'logic/explore_bloc/explore_bloc.dart';
import 'logic/explore_bloc/explore_event.dart';
import 'presentation/screens/main_navigation.dart';

void main() {
  runApp(const HeritageCompassApp());
}

class HeritageCompassApp extends StatelessWidget {
  const HeritageCompassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ExploreBloc>(
          // We initialize the Bloc and immediately fire the fetch event
          create: (context) => ExploreBloc(WikiApiService())..add(FetchNearbyHeritage()),
        ),
      ],
      child: MaterialApp(
        title: 'The Heritage Compass',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0A0A0A),
          primaryColor: const Color(0xFFD4AF37), 
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontFamily: 'Georgia', 
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFFF4F4F0),
            ),
          ),
        ),
        home: const MainNavigation(),
      ),
    );
  }
}