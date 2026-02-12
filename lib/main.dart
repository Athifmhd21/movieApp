import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movie_app/services/api_services.dart';
import 'package:movie_app/core/features/movies/model/movie_repository.dart';
import 'package:movie_app/core/features/movies/viewmodel/movies_viewmodel.dart';

import 'package:movie_app/core/features/movies/view/movies_view.dart';

void main() {
  final repo = MovieRepository(ApiService());

  runApp(
    ChangeNotifierProvider(
      create: (_) => MovieViewModel(repo),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Explorer',
      theme: ThemeData(brightness: Brightness.dark, useMaterial3: true),

      home: const HomeScreen(),
    );
  }
}
