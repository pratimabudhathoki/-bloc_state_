// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:ns_devil/models/pagination_model.dart';
// import 'package:ns_devil/repository/pagination_repository.dart';
// import 'pagination_event.dart';
// import 'pagination_state.dart';

// class PaginationBloc extends Bloc<PaginationEvent, PaginationState> {
//   final PaginationRepository repository;

//   PaginationBloc({required this.repository}) : super(PaginationInitial()) {
//     on<FetchPaginationEvent>(_onFetchPagination);
//   }

//   Future<void> _onFetchPagination(
//     FetchPaginationEvent event,
//     Emitter<PaginationState> emit,
//   ) async {
//     final currentState = state;

//     try {
//       if (currentState is PaginationLoaded) {
//         // Load more → keep existing data
//         final newData = await repository.getPosts(
//           event.context,
//           skip: event.skip,
//           limit: event.limit,
//         );

//         final List<Post> updatedPosts = [
//           ...currentState.paginationModel.posts ?? <Post>[],
//           ...newData.posts ?? <Post>[],
//         ];

//         emit(PaginationLoaded(
//           PaginationModel(
//             posts: updatedPosts,
//             total: newData.total,
//             skip: newData.skip,
//             limit: newData.limit,
//           ),
//           isLoadMore: true,
//         ));
//       } else {
//         // First load
//         emit(PaginationLoading());
//         final data = await repository.getPosts(
//           event.context,
//           skip: event.skip,
//           limit: event.limit,
//         );
//         emit(PaginationLoaded(data));
//       }
//     } catch (e) {
//       emit(PaginationError(e.toString()));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/models/pagination_model.dart';
import 'package:ns_devil/repository/pagination_repository.dart';
import 'pagination_event.dart';
import 'pagination_state.dart';

class PaginationBloc extends Bloc<PaginationEvent, PaginationState> {
  final PaginationRepository repository;

  PaginationBloc({required this.repository}) : super(PaginationInitial()) {
    on<FetchPaginationEvent>(_onFetchPagination);
  }

  Future<void> _onFetchPagination(
    FetchPaginationEvent event,
    Emitter<PaginationState> emit,
  ) async {
    final currentState = state;

    try {
      if (event.isLoadMore && currentState is PaginationLoaded) {
        // Start load more (show bottom loader)
        emit(PaginationLoaded(
          paginationModel: currentState.paginationModel,
          hasMore: currentState.hasMore,
          isLoadMore: true, // show bottom loader while fetching
        ));

        // Fetch next page
        final newData = await repository.getPosts(
          event.context,
          skip: event.skip,
          limit: event.limit,
        );

        final List<Post> updatedPosts = [
          ...currentState.paginationModel.posts ?? <Post>[],
          ...newData.posts ?? <Post>[],
        ];

        final bool hasMore = updatedPosts.length < (newData.total ?? 0);

        // Emit final loaded state (stop bottom loader)
        emit(PaginationLoaded(
          paginationModel: PaginationModel(
            posts: updatedPosts,
            total: newData.total,
            skip: newData.skip,
            limit: newData.limit,
          ),
          hasMore: hasMore,
          isLoadMore: false, // stop bottom loader
        ));
      } else {
        // First load (fullscreen loader)
        emit(PaginationLoading());

        final data = await repository.getPosts(
          event.context,
          skip: event.skip,
          limit: event.limit,
        );

        final bool hasMore = (data.posts?.length ?? 0) < (data.total ?? 0);

        emit(PaginationLoaded(
          paginationModel: data,
          hasMore: hasMore,
          isLoadMore: false,
        ));
      }
    } catch (e) {
      emit(PaginationError(e.toString()));
    }
  }
}
