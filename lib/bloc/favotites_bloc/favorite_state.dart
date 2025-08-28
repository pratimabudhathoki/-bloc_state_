// favorite_state.dart
import 'package:equatable/equatable.dart';
import '../../core/utils/hive_setup.dart';

abstract class FavoritesState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Initial state
class FavoritesInitial extends FavoritesState {}

// Loaded state with list of favorites
class FavoritesLoaded extends FavoritesState {
  final List<PostHive> favorites;

  FavoritesLoaded({required this.favorites});

  @override
  List<Object?> get props => [favorites];
}
