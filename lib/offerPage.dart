import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class OfferPage extends StatelessWidget {
  final List<String> imageUrls = [
    'https://images.unsplash.com/photo-1658568494930-ced18b37e5e4?ixlib=rb-4.1.0&auto=format&fit=crop&w=800&q=60',
    'https://i.pinimg.com/236x/cb/cb/1c/cbcb1cf8c99d5ddbd33f7c0543c217bf.jpg',
    'https://zerofeelisted.com/blog/wp-content/uploads/2024/04/I-Accepted-An-Offer-On-My-HouseNow-What-1024x573.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: imageUrls
          .map(
            (url) => ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                url,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          )
          .toList(),
      options: CarouselOptions(
        height: 400,
        aspectRatio: 16 / 9,
        viewportFraction: 0.8,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        enlargeFactor: 0.3,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
