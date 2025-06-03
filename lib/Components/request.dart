import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Components/general_list.dart';
import 'package:news_app_ui_setup_main2/Models/service_model.dart';
import 'package:news_app_ui_setup_main2/Services/news_service.dart';

class Request extends StatefulWidget {
  const Request({
    super.key,
    required this.category,
  });

  @override
  State<Request> createState() => _RequestState();
  final String category;
}

var future;

class _RequestState extends State<Request> {
  @override
  void initState() {
    super
        .initState(); //علشان هو في سكوب تاني widget.لما نيجي نستخدم الفاليبل لازم نستخمده كده StatefulWidget في
    future = NewsService(Dio()).getNewsService(Category: widget.category);
  } //build هنا علشان برده لو حطيناه تحت في  Request عملنا ال

  // هيتناده كذه مره
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ServiceModel>>(
      // علشان ده نوع البيانات الي راجعه Widget قبل اسم ال <List<ArticleClass>> عملنا
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          // لو فيه داتا
          return GeneralList(ServiceModelList: snapshot.data!);
        } else if (snapshot.hasError) {
          // لو مفيش داتا
          return SliverToBoxAdapter(
            child: Center(
              child: Text('Opps, there was an error. try later.'),
            ),
          );
        } else {
          return SliverToBoxAdapter(
            child: Center(
              // لو  الداتا لسه مجتش
              child: CircularProgressIndicator(
                // الدايره الي بتحمل ديه
                color: Colors.blue,
              ),
            ),
          );
        }
      },
    );
  }
}
