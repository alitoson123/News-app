import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Models/cards_model.dart';
import 'package:news_app_ui_setup_main2/Screens/cards_page.dart';

class CardsCompo extends StatelessWidget {
  const CardsCompo({
    super.key,
    required this.CardsModelObject,
  });
  final CardsModel CardsModelObject;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return CardsPage(
                category: CardsModelObject.text,
              );
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: 260,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage( //علشان نحط الصوره خلفيه 
                image: AssetImage(CardsModelObject.image), fit: BoxFit.cover),
          ),
          child: Center(
            child: Text(
              CardsModelObject.text,
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}
