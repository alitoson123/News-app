import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Components/general_compo.dart';
import 'package:news_app_ui_setup_main2/Models/service_model.dart';

class GeneralList extends StatelessWidget {
  const GeneralList({super.key, required this.ServiceModelList});
  final List<ServiceModel> ServiceModelList;

  @override
  Widget build(BuildContext context) {
    // عملنا ليست من نفس نوع الكلاس علشان نحط الي هييجي من طلب البيانات ونستخدمها تحت بقي
    return SliverList(
      // sliver بتعاعت  widget او expanded من نفس النوع وكده مش لازم نحط list فعملنا expanded علشان شيلنا ال
      delegate: SliverChildBuilderDelegate(
        childCount: ServiceModelList.length,
        (context, index) {
          return GeneralCompo(
            ServiceModelObject: ServiceModelList[index],
          );
        },
      ),
    );
  }
}
