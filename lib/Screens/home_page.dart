import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Components/cards_list.dart';
import 'package:news_app_ui_setup_main2/Components/request.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'News',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
            Text(
              'cloud',
              style: TextStyle(
                color: Colors.orange,
              ),
            ),
          ],
        ),
        elevation: 0, //  ملوش ظل appbar لعمل ال
      ),
      body: CustomScrollView(
        // card & news للصفحه كامله ب scroll لعمل
        slivers: [
          // expanded لازم نحط ال ويدجيت ديه قبل كل ويدجيت ومينفعش نحطهاا في ويدجيت فيها
          SliverToBoxAdapter(child: CardsList()),
          Request(
            category: 'general',
          ),
        ],
      ),
    );
  }
}
