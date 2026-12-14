/// Katalogdaki bir ürünü temsil eden model sınıfı.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String currency;
  final String category;
  final String image; // assets/images/... yolu
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.category,
    required this.image,
    required this.specs,
  });

  /// JSON (Map) verisinden Product nesnesi oluşturur.
  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = (json['specs'] as Map<String, dynamic>?) ?? {};
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      category: json['category'] as String? ?? 'Diğer',
      image: json['image'] as String,
      specs: rawSpecs.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  /// Product nesnesini tekrar JSON (Map) yapısına çevirir.
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'description': description,
        'price': price,
        'currency': currency,
        'category': category,
        'image': image,
        'specs': specs,
      };
}
