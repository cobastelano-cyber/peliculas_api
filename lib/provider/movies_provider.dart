import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:movie_app/models/movie.dart';
import 'package:movie_app/models/movies_popular.dart';
import 'package:movie_app/models/now_playing_response.dart';

class MoviesProvider extends ChangeNotifier {
  String _apiKey = 'ccf3e366d086f8389dd12bf5809d6e4e';
  String _baseUrl = 'api.themoviedb.org';
  String _language = 'es-MX';

  List<Movie> onDisplayMovies = [];
  List<Movie> popularMovies = [];

  MoviesProvider() {
    this.getOnDisplayMovies();
    this.getPopularMovies();
    print('hola');
  }

  getOnDisplayMovies() async {
    var url = Uri.http(_baseUrl, '3/movie/now_playing', {
      'api_key': _apiKey,
      'language': _language,
      'page': '1',
    });
    final response = await http.get(url);
    final nowPlayingResponse = NowPlayingResponse.fromJson(response.body);

    print(nowPlayingResponse.results[0]);

    onDisplayMovies = nowPlayingResponse.results;

    notifyListeners();
  }

  getPopularMovies() async {
    var url = Uri.http(_baseUrl, '3/movie/popular', {
      'api_key': _apiKey,
      'language': _language,
      'page': '1',
    });
    final response = await http.get(url);
    final popularResponse = PopularResponse.fromJson(response.body);

    print(popularResponse.results[0]);

    popularMovies = popularResponse.results;

    notifyListeners();
  }
}
