import 'package:flutter/material.dart';
import 'package:ns_devil/service/pagination_service.dart';
import '../models/pagination_model.dart';


class PaginationRepository {
  final PaginationService service;

  PaginationRepository({required this.service});

  Future<PaginationModel> getPosts(
    BuildContext context, {
    required int skip,
    required int limit,
  }) async {
    final response =
        await service.fetchPosts(context: context, skip: skip, limit: limit);
    return PaginationModel.fromJson(response);
  }
}
