import 'package:noxgallery/model/artwork.dart';

class BundlesPixArt extends Artwork {
  final String jumlahArtwork;
  final String artist;
  final List<String> imageList;

  const BundlesPixArt({
    required super.imageUrl,
    required super.title,
    required super.description,
    required super.price,
    required this.jumlahArtwork,
    required this.artist,
    required this.imageList,
  });
}

List<Artwork> artworks = [
  const BundlesPixArt(
    title: 'Cat General Pack',
    description: 'Complete cat character pack from various breeds',
    imageUrl: 'assets/maine_coon.png',
    price: '300.000',
    jumlahArtwork: '8',
    artist: 'Eni Noviasari',
    imageList: [
      'assets/bengal.png',
      'assets/bombay.png',
      'assets/ragdoll.png',
      'assets/siamese.png',
      'assets/domestic.png',
      'assets/devon_rex.png',
      'assets/persian.png',
      'assets/sphynx.png',
    ],
  ),
];