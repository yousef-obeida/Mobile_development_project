import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'product.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // The list starts empty; the spinner shows until it is filled
  List<Product> products = [];

  // One GET request: download the JSON and turn it into a list of Product
  Future<void> getProducts() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/products'));
    final decodedData = jsonDecode(response.body);

    List<Product> downloaded = [];
    for (var item in decodedData['products']) {
      downloaded.add(Product.fromJson(item));
    }

    setState(() {
      products = downloaded;
    });
  }

  @override
  void initState() {
    super.initState();
    getProducts(); // start the download when the page opens
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: products.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.thumbnail,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(product.title),
                  subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                );
              },
            ),
    );
  }
}
