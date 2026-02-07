import 'dart:convert';
import 'dart:developer';
import 'package:api_tutorial/repository/data/response_data.dart';
import 'package:api_tutorial/repository/models/products_response_model.dart';
import 'package:http/http.dart' as http;


class ApiServices {
  final String baseUrl = "https://dummyjson.com";


  // GET all products
  Future<ProductsResponseModel> getAllProducts() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products"),
      );

      log(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        final productsResponse =
        ProductsResponseModel.fromJson(data);

        // Optional: store globally if you need it
        ResponseData.productsResponseModel = productsResponse;

        return productsResponse;
      } else {
        throw Exception(
          "Failed to load products: ${response.statusCode}",
        );
      }
    } catch (err) {
      print("getAllProducts error: $err");
      rethrow; // lets caller handle the error properly
    }
  }



}
