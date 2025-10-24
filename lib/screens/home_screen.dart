import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/data_movies.dart';
import '../models/movie.dart';
import '../widgets/movie_carousel.dart';
import '../widgets/movie_swiper.dart';
import 'more_movie_screen.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _goToDetail(BuildContext context, Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 600;
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return Scaffold(
      backgroundColor: Colors.black,
      // Buat area hitam di atas (status bar)
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.black, // warna hitam status bar
          statusBarIconBrightness: Brightness.light, // ikon putih
          statusBarBrightness: Brightness.dark, // untuk iOS
        ),
        child: Column(
          children: [
            // ⬛ Status bar area manual (tinggi sesuai status bar)
            Container(
              height: MediaQuery.of(context).padding.top,
              color: Colors.black,
            ),

            // 🔷 AppBar manual biar bisa beda warna
            Container(
              color: const Color.fromRGBO(20, 20, 150, 1),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              width: double.infinity,
              child: const Center(
                child: Text(
                  "Now Playing",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // 🔽 Konten scroll
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 6),
                    MovieCarousel(
                      movies: dataMovies,
                      onTap: (movie) => _goToDetail(context, movie),
                    ),
                    const SizedBox(height: 6),

                    // 🔹 Bagian Trending
                    Container(
                      color: const Color.fromRGBO(20, 20, 150, 1),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Trending',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const MoreMovieScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'More...',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                color: Colors.white70,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    MovieSwiper(
                      movies: dataMovies,
                      onTap: (movie) => _goToDetail(context, movie),
                    ),
                    const SizedBox(height: 20),

                    if (isWeb)
                      const Text(
                        "Responsive Web View",
                        style: TextStyle(fontSize: 20),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
