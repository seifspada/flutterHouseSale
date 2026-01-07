import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class OfferPage extends StatelessWidget {
  OfferPage({Key? key}) : super(key: key);

  final List<String> images = [
    'assets/img1.jpg',
    'assets/img2.png',
    'assets/img3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: images
          .map(
            (imagePath) => ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          )
          .toList(),
      options: CarouselOptions(
        height: 200, // ✅ Reduced height to fit better
        aspectRatio: 16 / 9,
        viewportFraction: 0.8,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        enlargeFactor: 0.3,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
