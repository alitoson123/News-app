import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Components/cards_compo.dart';
import 'package:news_app_ui_setup_main2/Models/cards_model.dart';

class CardsList extends StatelessWidget {
  CardsList({super.key});
  final List CardsModelList = [
    CardsModel(image: 'assets/business.avif', text: 'business'),
    CardsModel(image: 'assets/entertaiment.avif', text: 'entertaiment'),
    CardsModel(image: 'assets/technology.jpeg', text: 'technology'),
    CardsModel(image: 'assets/health.avif', text: 'health'),
    CardsModel(image: 'assets/science.avif', text: 'science'),
    CardsModel(image: 'assets/sports.avif', text: 'sports'),
    CardsModel(image: 'assets/weather.avif', text: 'weather'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // make the scroll horizontal افقي
        itemCount: CardsModelList.length,
        itemBuilder: (context, index) {
          return CardsCompo(CardsModelObject: CardsModelList[index]);
        },
      ),
    );
  }
}
