class Product {
  const Product({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.price,
    required this.image,
  });

  final int id;
  final String title;
  final String subTitle;
  final String description;
  final double price;
  final String image;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      subTitle: (json['brand'] ?? json['category'] ?? '').toString(),
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['thumbnail'] as String,
    );
  }
}