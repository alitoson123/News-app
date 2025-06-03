import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Components/request.dart';

class CardsPage extends StatelessWidget {
  const CardsPage({
    super.key,
    required this.category,
  });
  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          Request(
            category: '$category',
          )
        ],
      ),
    );
  }
}
