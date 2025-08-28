import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_bloc.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_event.dart';
import 'package:ns_devil/bloc/pagination_bloc/pagination_state.dart';
import 'package:ns_devil/models/pagination_model.dart';
import 'package:ns_devil/routes/app_router.dart';

import 'package:ns_devil/widgets/customAppbar.dart';
import 'package:ns_devil/widgets/custom_tile.dart';
import 'package:ns_devil/widgets/search_bar_widget.dart';

class PaginationPage extends StatefulWidget {
  const PaginationPage({super.key});

  @override
  State<PaginationPage> createState() => _PaginationPageState();
}

class _PaginationPageState extends State<PaginationPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  int skip = 0;
  final int limit = 10;
  List<Post> _allPosts = []; // keep full data
  List<Post> _filteredPosts = []; // for search filter

  @override
  void initState() {
    super.initState();
    _loadInitial();
    _scrollController.addListener(_onScroll);
  }

  void _loadInitial() {
    skip = 0;
    context.read<PaginationBloc>().add(FetchPaginationEvent(
          context: context,
          skip: skip,
          limit: limit,
        ));
  }

  void _onScroll() {
    final state = context.read<PaginationBloc>().state;
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (state is PaginationLoaded && state.hasMore && !state.isLoadMore) {
        skip += limit;
        context.read<PaginationBloc>().add(FetchPaginationEvent(
              context: context,
              skip: skip,
              limit: limit,
              isLoadMore: true,
            ));
      }
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredPosts = _allPosts;
      } else {
        _filteredPosts = _allPosts
            .where((post) =>
                (post.title ?? "").toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            leadingIcon: Icons.arrow_back_ios,
            text: "Lists",
            trailingIcon: Icons.favorite,
            onTrailingPressed: () {
              Navigator.pushNamed(context, AppRoutes.favorite);
            },
          ),
          SearchBarWidget(
            controller: _searchController,
            onChanged: _onSearchChanged,
          ),
          Expanded(
            child: BlocBuilder<PaginationBloc, PaginationState>(
              builder: (context, state) {
                if (state is PaginationLoading && skip == 0) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is PaginationError) {
                  return Center(child: Text("Error: ${state.message}"));
                } else if (state is PaginationLoaded) {
                  // store all posts once fetched
                  _allPosts = state.paginationModel.posts ?? [];
                  if (_searchController.text.isEmpty) {
                    _filteredPosts = _allPosts;
                  }
                  return _buildPostsList(_filteredPosts,
                      isLoadMore: state.isLoadMore);
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsList(List<Post> posts, {bool isLoadMore = false}) {
    return ListView.builder(
      controller: _scrollController,
      itemCount: posts.length + (isLoadMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == posts.length && isLoadMore) {
          return const Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final post = posts[index];
        return CustomTile(post: post);
      },
    );
  }
}
