import 'dart:async';
import 'package:flutter/material.dart';
import 'package:movie_app/core/features/movies/model/movie_repository.dart';
import 'package:movie_app/core/features/movies/model/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MovieViewModel extends ChangeNotifier {
  final MovieRepository repo;

  MovieViewModel(this.repo);

  List<Movie> movies = [];
  List<int> favorites = [];

  bool loading = false;
  int page = 1;
  bool hasMore = true;

  /// FETCH POPULAR
  Future<void> fetchMovies({bool refresh = false}) async {
    if (loading) return;

    loading = true;
    notifyListeners();

    if (refresh) {
      page = 1;
      movies.clear();
    }

    final newMovies = await repo.getPopular(page);

    movies.addAll(newMovies);
    page++;

    loading = false;
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    favorites = prefs.getStringList("fav")?.map(int.parse).toList() ?? [];
    notifyListeners();
  }

  Future<void> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();

    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }

    await prefs.setStringList(
      "fav",
      favorites.map((e) => e.toString()).toList(),
    );

    notifyListeners();
  }

  bool isFav(int id) => favorites.contains(id);

  /// SEARCH
  List<Movie> searchResults = [];
  Timer? debounce;

  void searchMovies(String query) {
    debounce?.cancel();

    debounce = Timer(const Duration(milliseconds: 500), () async {
      loading = true;
      notifyListeners();

      searchResults = await repo.search(query);

      loading = false;
      notifyListeners();
    });
  }
}
