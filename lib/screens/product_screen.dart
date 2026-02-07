import 'package:flutter/material.dart';
import '../services.dart';
import '../repository/data/response_data.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final ApiServices apiService = ApiServices();

  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      await apiService.getAllProducts();
      setState(() {}); // refresh UI after global data update
    } catch (e) {
      setState(() {
        errorMessage = "Failed to load products";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final products =
        ResponseData.productsResponseModel?.products;

    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: _buildBody(products),
    );
  }

  Widget _buildBody(List? products) {
    // ⏳ Loading state
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // ❌ Error state
    if (errorMessage != null) {
      return Center(
        child: Text(errorMessage!),
      );
    }

    // 💤 Empty state
    if (products == null || products.isEmpty) {
      return const Center(
        child: Text("No products available"),
      );
    }

    // ✅ Success state
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ListTile(
          leading: Image.network(
            product.thumbnail,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
          title: Text(product.title),
          subtitle: Text("\$${product.price}"),
        );
      },
    );
  }
}


// import 'package:flutter/material.dart';
// import '../services.dart';
// import '../repository/models/products_response_model.dart';
//
// class ProductScreen extends StatefulWidget {
//   const ProductScreen({super.key});
//
//   @override
//   State<ProductScreen> createState() => _ProductScreenState();
// }
//
// class _ProductScreenState extends State<ProductScreen> {
//   final ApiServices apiService = ApiServices();
//
//   bool isLoading = false;
//   String? errorMessage;
//   ProductsResponseModel? productsResponse;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchProducts();
//   }
//
//   Future<void> fetchProducts() async {
//     setState(() {
//       isLoading = true;
//       errorMessage = null;
//     });
//
//     try {
//       final result = await apiService.getAllProducts();
//       setState(() {
//         productsResponse = result;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = "Failed to load products";
//       });
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Products")),
//       body: _buildBody(),
//     );
//   }
//
//   Widget _buildBody() {
//     // ⏳ Loading
//     if (isLoading) {
//       return const Center(
//         child: CircularProgressIndicator(),
//       );
//     }
//
//     // ❌ Error
//     if (errorMessage != null) {
//       return Center(
//         child: Text(errorMessage!),
//       );
//     }
//
//     // ✅ Success
//     if (productsResponse != null) {
//       final products = productsResponse!.products;
//
//       return ListView.builder(
//         itemCount: products?.length,
//         itemBuilder: (context, index) {
//           final product = products?[index];
//           return ListTile(
//             leading: Image.network(
//               '${product?.thumbnail}',
//               width: 50,
//               height: 50,
//               fit: BoxFit.cover,
//             ),
//             title: Text('${product?.title}'),
//             subtitle: Text("\$${'${product?.price}'}"),
//           );
//         },
//       );
//     }
//
//     // 💤 Empty state
//     return const Center(
//       child: Text("No data"),
//     );
//   }
// }
