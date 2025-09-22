import 'package:flutter/material.dart';
import 'login_page.dart';
import 'package:noxgallery/model/artwork.dart';
import 'package:noxgallery/model/bundles.dart';
import 'package:noxgallery/model/singles.dart';

class ArtworkDetailPage extends StatelessWidget {
  final SinglePixArt artwork;

  const ArtworkDetailPage({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(artwork.title),
        backgroundColor: const Color.fromARGB(255, 14, 31, 101),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromARGB(255, 14, 31, 101),
                Color.fromARGB(255, 116, 6, 69),
              ],
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                artwork.imageUrl,
                fit: BoxFit.cover,
                height: 600,
                width: 600,
              ),
              const SizedBox(height: 16),
              Text(
                artwork.title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Artist: ${(artwork as SinglePixArt).artist}',
                style: const TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Color.fromARGB(255, 221, 221, 221),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Harga: ${artwork.price}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 221, 221, 221),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Height: ${(artwork as SinglePixArt).height}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 221, 221, 221),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Height: ${(artwork as SinglePixArt).width}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 221, 221, 221),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                artwork.description,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 221, 221, 221),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}