import 'package:flutter/material.dart';
import 'package:http_si_a/models/cat_model.dart';
import 'package:http_si_a/services/cat_service.dart';
import 'package:http_si_a/views/cat_detail_page.dart';

class CatPageController {
  //handle get data dari service
  Future<List<CatModel>> fetchCats() async {
    return await CatService.fetchCatData();
  }
  //handle navigasi ke detail page
  void goToDetail(BuildContext context, CatModel cat) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CatDetailPage(cat: cat)),
    );
  }
}
