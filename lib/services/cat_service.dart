

import 'dart:convert';
import 'package:http_si_a/models/cat_model.dart';
import 'package:http/http.dart' as http;  

class CatService {
    static final String baseUrl = "https://catfact.ninja/breeds";

    static Future<List<CatModel>> fetchCatData() async {
      final response = await http.get(Uri.parse(baseUrl));
      if(response.statusCode == 200){
        final data = jsonDecode(response.body);
        List cats = data['data'];
        return cats.map((cat) => CatModel.fromJson(cat)).toList();
      }
      else{
        throw Exception(
          "Gagal Fetch API"
        );
      }
    }
}