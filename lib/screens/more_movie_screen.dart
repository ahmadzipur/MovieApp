import 'package:flutter/material.dart';

class MoreMovieScreen extends StatelessWidget {
  const MoreMovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('More Movies'),
        backgroundColor: Colors.black,
      ),
      body: const Center(
        child: Text(
          'List of More Movies Here...',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
