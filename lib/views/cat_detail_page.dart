import 'package:flutter/material.dart';
import 'package:http_si_a/controllers/cat_detail_page_controller.dart';
import 'package:http_si_a/models/cat_model.dart';

class CatDetailPage extends StatelessWidget {
  final CatModel cat;
  const CatDetailPage({super.key, required this.cat});

  @override
  Widget build(BuildContext context) {
    final controller = CatDetailPageController(cat);

    return Scaffold(
      appBar: AppBar(title: Text(cat.breed)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Breed: ${cat.breed}", style: const TextStyle(fontSize: 18)),
            Text("Country: ${cat.country}"),
            Text("Origin: ${cat.origin}"),
            Text("Coat: ${cat.coat}"),
            Text("Pattern: ${cat.pattern}"),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => controller.showOriginInfo(context),
              child: const Text("Tampilkan Asal"),
            ),
          ],
        ),
      ),
    );
  }
}
