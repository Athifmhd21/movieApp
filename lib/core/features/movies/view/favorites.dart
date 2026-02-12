import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_app/core/features/movies/viewmodel/movies_viewmodel.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MovieViewModel>();

    final favMovies = vm.movies
        .where((m) => vm.favorites.contains(m.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favMovies.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
              itemCount: favMovies.length,
              itemBuilder: (c, i) {
                final m = favMovies[i];

                return ListTile(
                  leading: Image.network(
                    "https://image.tmdb.org/t/p/w500${m.poster}",
                    width: 50,
                  ),
                  title: Text(m.title),
                );
              },
            ),
    );
  }
}
