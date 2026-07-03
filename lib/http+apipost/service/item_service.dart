import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/item_model.dart';

class ItemService {
  static const String baseUrl = 'https://fakestoreapi.com';

  Future<List<Items>> getItems() async {
    final url = Uri.parse('$baseUrl/products');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List jsonData = jsonDecode(response.body);
      return jsonData.map((e) => Items.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }


  Future<Items> createItem(Items item) async {
    final url = Uri.parse('$baseUrl/products');

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(item.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('Your Product added Successfully ${response.body}');
      return Items.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to create product");
    }
  }
}