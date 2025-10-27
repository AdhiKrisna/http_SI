import 'package:flutter/material.dart';
import 'package:http_si_a/models/cat_model.dart';

class CatDetailPageController {
  final CatModel cat;

  CatDetailPageController(this.cat);

  void showOriginInfo(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Asal kucing ini: ${cat.origin}')),
    );
  }
}
