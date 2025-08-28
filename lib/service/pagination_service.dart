import 'package:flutter/material.dart';
import 'package:ns_devil/core/constants/api_constants.dart';
import 'package:ns_devil/core/utils/api_helpers.dart';

// class PaginationService {
//   Future<dynamic> fetchPosts({
//     required BuildContext context,
//     required int skip,
//     required int limit,
//   }) async {
//     return await ApiHelpers.get(
//       path: "${ApiConstants.pagination}?skip=$skip&limit=$limit",
//       context: context,
//     );
//   }
// }

class PaginationService {
  Future<dynamic> fetchPosts({
    required BuildContext context,
    required int skip,
    required int limit,
  }) async {
    return await ApiHelpers.get(
      path: ApiConstants.pagination, // <-- just use the base path
      context: context,
      queryParms: {
        "skip": skip,
        "limit": limit,
      },
    );
  }
}
