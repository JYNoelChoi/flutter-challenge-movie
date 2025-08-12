class MovieModel {
  final bool adult;
  final String backdropPath,
      originalLanguage,
      originalTitle,
      overview,
      posterPath,
      releaseDate,
      title;
  final List<int> genreIds;
  final int id;
  final double popularity, voteAverage;
  final int voteCount;

  MovieModel.fromJson(Map<String, dynamic> json)
    : adult = json['adult'],
      backdropPath = json['backdrop_path'],
      originalLanguage = json['original_language'],
      originalTitle = json['original_title'],
      overview = json['overview'],
      posterPath = json['poster_path'],
      releaseDate = json['release_date'],
      title = json['title'],
      genreIds = json['genre_ids'].cast<int>(),
      id = json['id'],
      popularity = json['popularity'],
      voteAverage = json['vote_average'],
      voteCount = json['vote_count'];

  String getPosterPath() {
    return "https://image.tmdb.org/t/p/w500$posterPath";
  }

  String getBackDropPath() {
    return "https://image.tmdb.org/t/p/w500$backdropPath";
  }
}
