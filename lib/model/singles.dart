
import 'package:noxgallery/model/artwork.dart'; // For

class SinglePixArt extends Artwork {
  final String artist;
  final int width;
  final int height;

  const SinglePixArt({
    required super.imageUrl,
    required super.title,
    required super.description,
    required super.price,
    required this.artist,
    required this.width,
    required this.height,
  });
}

List<Artwork> artworks = [

  const SinglePixArt(
    imageUrl: 'assets/bengal.png',
    title: 'Bengal',
    description: 'A pixel art of a Bengal cat sitting gracefully.',
    price: '15.000',
    artist: 'Eni Noviasari',
    width: 100,
    height: 100,
  ),
  const SinglePixArt(
    title: 'Maine Coon',
    description: 'A nice picture of maine coon cat',
    imageUrl: 'assets/maine_coon.png',
    price: '15.000',
    artist: 'Eni Noviasari',
    width: 100,
    height: 100,
  ),
  const SinglePixArt(
    title: 'Domestic Shorthair Cat',
    description: 'The pretty cat that u usually met in the street',
    imageUrl: 'assets/domestic.png',
    price: '15.000',
    artist: 'Eni Noviasari',
    width: 100,
    height: 100,
  ),
];