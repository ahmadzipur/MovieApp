import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../models/movie.dart';

class MovieSwiper extends StatelessWidget {
  final List<Movie> movies;
  final Function(Movie) onTap;

  const MovieSwiper({required this.movies, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      child: CardSwiper(
        cardsCount: movies.length,
        cardBuilder: (context, index, percentX, percentY) {
          final movie = movies[index];
          return GestureDetector(
            onTap: () => onTap(movie),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: FadeInImage.assetNetwork(
                placeholder: 'assets/images/placeholder.jpg',
                image: movie.posterUrl,
                fit: BoxFit.cover,
                imageErrorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              ),
            ),
          );
        },
        numberOfCardsDisplayed: movies.isEmpty
            ? 1
            : (movies.length < 3 ? movies.length : 3),
        scale: 0.9,
      ),
    );
  }
}
