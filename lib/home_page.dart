import 'package:flutter/material.dart';
import 'login_page.dart';
import 'package:noxgallery/model/artwork.dart' as seni;
import 'package:noxgallery/model/bundles.dart' as bundles;
import 'package:noxgallery/model/singles.dart' as singles;
import 'details.dart';

class ArtGallery extends StatelessWidget {
  const ArtGallery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 28, 7, 119)),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          },
        ),
        title: const Text('Katalog NoxGallery'),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 63, 27, 140),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 237, 210, 242),
              Color.fromARGB(255, 189, 148, 239),
              Color.fromARGB(255, 94, 29, 179),
            ],
          ),
        ),
        child: ListView.builder(
          itemCount: singles.artworks.length,
          itemBuilder: (context, index) {
            final artwork = singles.artworks[index];
            return InkWell( // Tambahkan InkWell di sini
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ArtworkDetailPage(artwork: artwork as singles.SinglePixArt),
                  ),
                );
              },
              
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 8.0),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15.0),
                  border: Border.all(color: const Color.fromARGB(179, 29, 10, 111), width: 1.0),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 180,
                        height: 180,
                        child: Image.asset(
                          artwork.imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              artwork.title,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 32, 6, 109),
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              'Harga: ${artwork.price}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color.fromARGB(255, 60, 36, 134),
                              ),
                            ),
                            const SizedBox(height: 7),
                            if (artwork is singles.SinglePixArt)
                              Text(
                                'Deskripsi: ${artwork.description}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color.fromARGB(255, 60, 36, 134),),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}