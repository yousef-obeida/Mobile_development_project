// One product from https://dummyjson.com/products
class Product {
  final String title;
  final double price;
  final String thumbnail;

  Product({
    required this.title,
    required this.price,
    required this.thumbnail,
  });

  // Turns one JSON map from the API into a Product object
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'],
    );
  }
}
