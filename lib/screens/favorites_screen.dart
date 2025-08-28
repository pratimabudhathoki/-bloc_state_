import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ns_devil/bloc/favotites_bloc/favorite-event.dart';
import 'package:ns_devil/bloc/favotites_bloc/favorite_bloc.dart';
import 'package:ns_devil/bloc/favotites_bloc/favorite_state.dart';
import 'package:ns_devil/widgets/custom_tile.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoaded) {
            if (state.favorites.isEmpty) {
              return const Center(child: Text("No favorites yet"));
            }

            return ListView.builder(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                final postHive = state.favorites[index];

                return Dismissible(
                  key: Key(postHive.id.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    context
                        .read<FavoritesBloc>()
                        .add(RemoveFavoriteEvent(postHive.id));
                  },
                  child: CustomTile(
                    post: postHive.toApiPost(),
                  ),
                );
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
