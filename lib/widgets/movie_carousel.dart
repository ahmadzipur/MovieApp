import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../models/movie.dart';

class MovieCarousel extends StatelessWidget {
  final List<Movie> movies;
  final Function(Movie) onTap;

  const MovieCarousel({required this.movies, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 350,
        enlargeCenterPage: true,
        autoPlay: true,
        viewportFraction: 0.6,
        padEnds: true,
        enableInfiniteScroll: true,
      ),
      items: movies.map((movie) {
        return GestureDetector(
          onTap: () => onTap(movie),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white, // 🎨 warna border
                width: 1, // 🔲 ketebalan border
              ),
              borderRadius: BorderRadius.circular(
                12,
              ), // biar sama dengan gambar
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(movie.posterUrl, fit: BoxFit.cover),
                  // efek overlay gradasi biar teks nanti bisa jelas
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromRGBO(0, 0, 0, 0.6),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  // Text di bagian bawah poster
                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.title,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${movie.year} • ${movie.genre}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          movie.description,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                          maxLines: 2, // deskripsi 2 baris saja
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
