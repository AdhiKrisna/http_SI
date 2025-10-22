import 'package:flutter/material.dart';
import 'package:http_si_a/services/cat_service.dart';

class CatPage extends StatelessWidget {
  const CatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kucing")),
      body: FutureBuilder(
        future: CatService.fetchCatData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error saat fetch API"));
          } else if (snapshot.data!.isEmpty || !snapshot.hasData) {
            return const Center(child: Text("Data Kosong!"));
          }
          final cats = snapshot.data!;
          return Center(
            child: Column(
              children: [
                Text(cats[0].breed),
                Text(cats[0].country),
                Text(cats[0].origin),
                Text(cats[0].coat),
                Text(cats[0].pattern),
              ],
            ),
          );
        },
      ),
    );
  }
}