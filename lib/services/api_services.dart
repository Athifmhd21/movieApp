import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  static const apiKey = "f23913bf54dfe7f89d67f39aef928e00";
  static const baseUrl = "https://api.themoviedb.org/3";

  Future<List<dynamic>> getPopular(int page) async {
    final res = await dio.get(
      "$baseUrl/movie/popular",
      queryParameters: {"api_key": apiKey, "page": page},
    );
    return res.data['results'];
  }

  Future<List<dynamic>> search(String query) async {
    final res = await dio.get(
      "$baseUrl/search/movie",
      queryParameters: {"api_key": apiKey, "query": query},
    );
    return res.data['results'];
  }

  Future<Map<String, dynamic>> getDetails(int id) async {
    final res = await dio.get(
      "$baseUrl/movie/$id",
      queryParameters: {"api_key": apiKey},
    );
    return res.data;
  }
}
