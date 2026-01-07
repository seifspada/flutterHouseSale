import 'package:flutter/material.dart';
import 'package:tp3/item_home.dart';
import 'package:tp3/offerPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OfferPage(),
        Expanded(
          child: ListView(children: [ItemHome(), ItemHome(), ItemHome()]),
        ),
      ],
    );
  }
}
