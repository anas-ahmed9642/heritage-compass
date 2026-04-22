import '../../data/models/place_model.dart';

abstract class ExploreState {}

class ExploreInitial extends ExploreState {}

class ExploreLoading extends ExploreState {}

class ExploreLoaded extends ExploreState {
  final List<PlaceModel> places;
  ExploreLoaded(this.places);
}

class ExploreError extends ExploreState {
  final String message;
  ExploreError(this.message);
}