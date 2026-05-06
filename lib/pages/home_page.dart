import 'package:flutter/material.dart';
import 'package:movie_app/provider/movies_provider.dart';
import 'package:movie_app/widgets/card_swipper_widget.dart';
import 'package:movie_app/widgets/movie_slider_widget.dart';
import 'package:provider/provider.dart' show Provider;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Películas en Cartelera'),
        actions: [
          IconButton(icon: Icon(Icons.search_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CardSwipperWidget(movies: moviesProvider.onDisplayMovies),
            MovieSliderWidget(
              movies: moviesProvider.popularMovies,
              title: 'Populares',
            ),
          ],
        ),
      ),
    );
  }
}
