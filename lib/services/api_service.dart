import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String base = "https://fakestoreapi.com/products";

  static Future<List> getProducts() async {
    final res = await http.get(Uri.parse(base));
    return jsonDecode(res.body);
  }

  static Future<Map> getProduct(int id) async {
    final res = await http.get(Uri.parse("$base/$id"));
    return jsonDecode(res.body);
  }
}
