class Movie {
  final String title;
  final String year;
  final String genre;
  final String description;
  final String synopsis;
  final String posterUrl;
  final String videoUrl;
  final List<String> cast;

  Movie({
    required this.title,
    required this.year,
    required this.genre,
    required this.description,
    required this.synopsis,
    required this.posterUrl,
    required this.videoUrl,
    required this.cast,
  });
}
