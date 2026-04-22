import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/wiki_api_service.dart';
import 'explore_event.dart';
import 'explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final WikiApiService apiService;

  ExploreBloc(this.apiService) : super(ExploreInitial()) {
    on<FetchNearbyHeritage>((event, emit) async {
      emit(ExploreLoading()); // Triggers the loading indicator
      try {
        final places = await apiService.fetchNearbyPlaces();
        if (places.isEmpty) {
          emit(ExploreError("No heritage sites found nearby."));
        } else {
          emit(ExploreLoaded(places)); // Sends data to the UI
        }
      } catch (e) {
        emit(ExploreError("Failed to fetch data. Check your connection."));
      }
    });
  }
}