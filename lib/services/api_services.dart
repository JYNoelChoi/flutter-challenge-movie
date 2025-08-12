import 'dart:convert';

import 'package:movie/models/movie_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static const String baseUrl = "https://movies-api.nomadcoders.workers.dev";
  static const String popular = "popular";
  static const String nowPlaying = "now-playing";
  static const String comingSoon = "coming-soon";

  static Future<List<MovieModel>> getPopularMovies() async {
    List<MovieModel> movieList = [];
    final url = Uri.parse("$baseUrl/$popular");
    final response = await http.get(url);
    // print(response.body);
    if (response.statusCode == 200) {
      final dynamic data = jsonDecode(response.body);
      // print("popular movie: ${data['results'][0]}");
      for (final movie in data['results']) {
        movieList.add(MovieModel.fromJson(movie));
        // print("popular movie popularity: ${movie['popularity']}");
      }
      return movieList;
    }
    throw Error();
  }

  static Future<List<MovieModel>> getNowPlayingMovies() async {
    List<MovieModel> movieList = [];
    final url = Uri.parse("$baseUrl/$nowPlaying");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final dynamic data = jsonDecode(response.body);
      for (final movie in data['results']) {
        movieList.add(MovieModel.fromJson(movie));
        // print("now playing movie: $movie");
      }
      return movieList;
    }
    throw Error();
  }

  static Future<List<MovieModel>> getComingSoonMovies() async {
    List<MovieModel> movieList = [];
    final url = Uri.parse("$baseUrl/$comingSoon");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final dynamic data = jsonDecode(response.body);
      for (final movie in data['results']) {
        movieList.add(MovieModel.fromJson(movie));
        // print("now playing movie: $movie");
      }
      return movieList;
    }
    throw Error();
  }
}
