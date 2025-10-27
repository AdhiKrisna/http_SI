import 'package:flutter/material.dart';
import 'package:http_si_a/controllers/cat_page_controller.dart';
import 'package:http_si_a/models/cat_model.dart';

class CatPage extends StatefulWidget {
  const CatPage({super.key});

  @override
  State<CatPage> createState() => _CatPageState();
}

class _CatPageState extends State<CatPage> {
  final CatPageController controller = CatPageController();
  List<CatModel> cats = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchCats();
  }

  void fetchCats() async {
    try {
      final data = await controller.fetchCats();
      setState(() {
        cats = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Kucing")),
      body: (isLoading)
          ? const Center(child: CircularProgressIndicator()) //kalau loading
          : (errorMessage != null)
              ? Center(child: Text("Error: $errorMessage")) //kalau error
              : (cats.isEmpty)
                  ? const Center(child: Text("Tidak ada data kucing")) //kalau data kosong
              : ListView.builder( // kalau data ada
                itemCount: cats.length,
                itemBuilder: (context, index) {
                  final cat = cats[index];
                  return ListTile(
                    title: Text(cat.breed),
                    subtitle: Text(cat.origin),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => controller.goToDetail(context, cat),
                  );
                },
              ),
    );
  }
}
