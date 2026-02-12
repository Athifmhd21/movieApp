import 'package:movie_app/services/api_services.dart';
import 'movie_model.dart';

class MovieRepository {
  final ApiService api;

  MovieRepository(this.api);

  Future<List<Movie>> getPopular(int page) async {
    final data = await api.getPopular(page);
    return data.map<Movie>((e) => Movie.fromJson(e)).toList();
  }

  Future<List<Movie>> search(String query) async {
    final data = await api.search(query);
    return data.map<Movie>((e) => Movie.fromJson(e)).toList();
  }
}
