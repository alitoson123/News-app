import 'package:dio/dio.dart';
import 'package:news_app_ui_setup_main2/Models/service_model.dart';

class NewsService {
  final Dio dio; // لعمل طلب للبيانات Dio اسمه class من  object اخذ

  NewsService(this.dio); //constructor في ال object استقبال ال

  Future<List<ServiceModel>> getNewsService({required String Category}) async {
    try {
      // علشان انت جايب بيانات من علي النت فبتاخد وقت async لازم تكون الفانكشن

      var response = await dio.get(//  عمل طلب لل بيانات واستقبالها في فاليبل
          'https://newsapi.org/v2/everything?q=$Category&apiKey=c7deb178aec044c7adbef736397d52fe');

      Map<String, dynamic> jsonData =
          response.data; // (علي حسب نوع البيانات) map تخزين الداتا في

      List<dynamic> Articles = jsonData[
          'articles']; //  (علي حسب نوع البيانات) list تخزين الجزا الي عايزينه من البيانات في

      List<ServiceModel> ServiceModelList =
          []; // من نوع الكلاس الي عملينه list of object عمل

      for (var item in Articles) {
        // list of map لوب علي
        ServiceModel ServiceModelObject = ServiceModel.fromJson(item);

        ServiceModelList.add(ServiceModelObject);
        // من نفس نوع الكلاس طبعا list of object في  object تخزين ال
      }
      return ServiceModelList; // list of object ل  return عمل
    } catch (e) {
      return [];
    }
  }
}
