import 'package:flutter/material.dart';
import 'package:news_app_ui_setup_main2/Models/service_model.dart';

class GeneralCompo extends StatelessWidget {
  GeneralCompo({
    super.key,
    required this.ServiceModelObject,
  });

  final ServiceModel ServiceModelObject;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          ClipRRect(
            // استحدمناها علشان نحلي الصوره مدوره شويه
            borderRadius:
                BorderRadius.circular(12.0),
            child: Image.network(
              _validateImageUrl(ServiceModelObject.image)
                  ? ServiceModelObject.image!
                  : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQni8VQKpEgKjy6Kh5hOri9S3_fw1Rd-oXUw&s',
              fit: BoxFit.cover, // Ensures the image covers the bounds
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  height: 150,
                  width: double.infinity,
                  child: const Icon(
                    Icons.broken_image,
                    color: Colors.grey,
                    size: 50,
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    color: Colors.blue,
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            (loadingProgress.expectedTotalBytes ?? 1)
                        : null,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8), // Add spacing between image and text
          Text(
            ServiceModelObject.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight:
                  FontWeight.bold, //علشان نخلي الخط تخين من غير منغير في الحجم
            ),
          ),
          const SizedBox(
              height: 4), // Add spacing between title and description
          Text(
            ServiceModelObject.description ?? 'No description',
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  /// Helper function to validate image URL
  bool _validateImageUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    final uri = Uri.tryParse(url);
    return uri != null && uri.hasAbsolutePath;
  }
}
