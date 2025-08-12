import 'package:flutter/material.dart';
import 'package:movie/models/movie_model.dart';
import 'package:movie/screens/detail_screen.dart';
import 'package:movie/widgets/movie_large.dart';

class MoviePoster extends StatelessWidget {
  final List<MovieModel> movieList;
  final double height, imageWidth;
  final bool hasTitle;

  const MoviePoster({
    super.key,
    required this.movieList,
    required this.height,
    required this.imageWidth,
    required this.hasTitle,
  });

  void onTopMovie({required BuildContext context, required MovieModel movie}) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => DetailScreen(movie: movie)));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: hasTitle ? height + 60 : height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          var movie = movieList[index];
          return Container(
            width: imageWidth,
            decoration: BoxDecoration(
              // border: BoxBorder.all(color: Colors.black),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    onTopMovie(context: context, movie: movie);
                  },
                  child: MovieLarge(
                    thumb: movie.getBackDropPath(),
                    width: imageWidth,
                    height: height,
                  ),
                ),
                hasTitle ? Text(movie.title) : Container(),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: movieList.length,
      ),
    );
  }
}
