import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:product_collection/models/model.dart';
import 'package:product_collection/utils/urls.dart';

class ProductController {
  List<Data> products = [];

  Future<void> getProduct() async {
    final response = await http.get(Uri.parse(Urls.readProduct));

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      ProductModel model = ProductModel.fromJson(jsonResponse);

      products = model.data ?? [];
    }
  }

  Future<bool> createProduct(Data data) async {
    final response = await http.post(
      Uri.parse(Urls.createProduct),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        "ProductName": data.productName,
        "ProductCode": data.productCode,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> updateProduct(Data data, String productId) async {
    final response = await http.put(
      Uri.parse(Urls.updateProduct(productId)),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        "ProductName": data.productName,
        "ProductCode": data.productCode,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> deleteProduct(String productId) async {
    final response = await http.delete(
      Uri.parse(Urls.deleteProduct(productId)),
    );

    if (response.statusCode == 200 || response.statusCode == 204) {
     await getProduct();
      return true;
    } else {
      return false;
    }
  }
}
