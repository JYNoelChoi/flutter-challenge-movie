import 'package:flutter/material.dart';
import 'package:movie/models/movie_model.dart';
import 'package:movie/services/api_services.dart';
import 'package:movie/widgets/movie_poster.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final Future<List<MovieModel>> popMovieList = ApiServices.getPopularMovies();
  final Future<List<MovieModel>> nowPlayingMovieList =
      ApiServices.getNowPlayingMovies();
  final Future<List<MovieModel>> comingSoonMovieList =
      ApiServices.getNowPlayingMovies();
  final TextStyle heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: Colors.black,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(30, 100, 30, 30),
        child: Column(
          children: [
            FutureBuilder(
              future: popMovieList,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Popular Movies", style: heading),
                      MoviePoster(
                        movieList: snapshot.data!,
                        height: 200,
                        imageWidth: 280,
                        hasTitle: false,
                      ),
                    ],
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
            SizedBox(height: 40),
            FutureBuilder(
              future: nowPlayingMovieList,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("On Cinema Movies", style: heading),
                      MoviePoster(
                        movieList: snapshot.data!,
                        height: 100,
                        imageWidth: 100,
                        hasTitle: true,
                      ),
                    ],
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
            SizedBox(height: 20),
            FutureBuilder(
              future: comingSoonMovieList,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Coming Soon", style: heading),
                      MoviePoster(
                        movieList: snapshot.data!,
                        height: 100,
                        imageWidth: 100,
                        hasTitle: true,
                      ),
                    ],
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
