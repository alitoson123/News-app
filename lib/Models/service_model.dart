class ServiceModel {
  final String? image;
  final String title;
  final String? description;

  ServiceModel(
      {required this.image, required this.title, required this.description});

  factory ServiceModel.fromJson(Json)
      {
        return ServiceModel(
          image: Json['urlToImage'],
          title: Json['title'],
          description: Json['description'],
        );
      }
}
