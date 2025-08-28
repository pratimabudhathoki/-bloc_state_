//import 'package:ns_devil/models/pagination_model.dart';


// abstract class PaginationState {}

// class PaginationInitial extends PaginationState {}

// class PaginationLoading extends PaginationState {}

// class PaginationLoaded extends PaginationState {
//   final PaginationModel paginationModel;
//   final bool isLoadMore; // for infinite scroll

//   PaginationLoaded(this.paginationModel, {this.isLoadMore = false});
// }

// class PaginationError extends PaginationState {
//   final String message;
//   PaginationError(this.message);
// }


import 'package:ns_devil/models/pagination_model.dart';

abstract class PaginationState {}

class PaginationInitial extends PaginationState {}

class PaginationLoading extends PaginationState {}

class PaginationLoaded extends PaginationState {
  final PaginationModel paginationModel;
  final bool hasMore;
  final bool isLoadMore;

  PaginationLoaded({
    required this.paginationModel,
    required this.hasMore,
    this.isLoadMore = false,
  });
}

class PaginationError extends PaginationState {
  final String message;
  PaginationError(this.message);
}
