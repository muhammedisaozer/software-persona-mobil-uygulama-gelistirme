class Product {
  final int id;
  final String name;
  final String brand;
  final String category;
  final String tagline;
  final String description;
  final double price;
  final double rating;
  final int stock;
  final String image;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.tagline,
    required this.description,
    required this.price,
    required this.rating,
    required this.stock,
    required this.image,
    required this.specs,
  });

  bool get inStock => stock > 0;

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'] as Map<String, dynamic>? ?? {};
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      brand: json['brand'] as String? ?? '',
      category: json['category'] as String? ?? 'Diğer',
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num? ?? 0).toDouble(),
      stock: json['stock'] as int? ?? 0,
      image: json['image'] as String,
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'brand': brand,
    'category': category,
    'tagline': tagline,
    'description': description,
    'price': price,
    'rating': rating,
    'stock': stock,
    'image': image,
    'specs': specs,
  };
}
