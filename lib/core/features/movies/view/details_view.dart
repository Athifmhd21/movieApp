import 'package:flutter/material.dart';
import 'package:movie_app/core/features/movies/model/movie_model.dart';

class DetailsScreen extends StatelessWidget {
  final Movie movie;

  const DetailsScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network("https://image.tmdb.org/t/p/w500${movie.poster}"),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(movie.overview),
            ),

            Text("⭐ ${movie.rating}"),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
