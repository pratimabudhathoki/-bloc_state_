// import 'package:flutter/material.dart';

// abstract class PaginationEvent {}

// class FetchPaginationEvent extends PaginationEvent {
//   final BuildContext context;
//   final int skip;
//   final int limit;

//   FetchPaginationEvent({
//     required this.context,
//     required this.skip,
//     required this.limit,
//   });
// }


import 'package:flutter/material.dart';

abstract class PaginationEvent {}

class FetchPaginationEvent extends PaginationEvent {
  final BuildContext context;
  final int skip;
  final int limit;
  final bool isLoadMore;

  FetchPaginationEvent({
    required this.context,
    required this.skip,
    required this.limit,
    this.isLoadMore = false,
  });
}
