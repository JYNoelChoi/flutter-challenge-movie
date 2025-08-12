import 'package:flutter/material.dart';
import 'package:movie/models/movie_model.dart';

class DetailScreen extends StatelessWidget {
  final MovieModel movie;

  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    // print("movie vote: ${movie.voteAverage}");
    void OnButonClick() {
      Navigator.of(context).pop();
    }

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Background Image (Bottom Layer)
          Image.network(movie.getPosterPath(), fit: BoxFit.cover),
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withAlpha(255),
                  Colors.black.withAlpha(120),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: const [0.0, 1],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  movie.title,
                  style: TextStyle(
                    color: Colors.white54,
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (int i = 0; i < 5; i++)
                      Icon(
                        i + 1 <= movie.voteAverage / 2
                            ? Icons.star
                            : Icons.star_border_outlined,
                        color: Colors.yellow,
                        size: 20,
                      ),
                    Text(
                      '2h 14min | Biography, Drama, Music',
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                  ],
                ),

                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SingleChildScrollView(
                        child: Text(
                          textAlign: TextAlign.start,
                          movie.overview,
                          style: TextStyle(color: Colors.white54, fontSize: 20),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        child: GestureDetector(
                          onTap: OnButonClick,
                          child: Container(
                            alignment: Alignment.center,
                            height: 50,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Colors.yellow,
                              borderRadius: BorderRadius.all(
                                Radius.circular(15),
                              ),
                            ),
                            child: Text(
                              "Buy Ticket",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
