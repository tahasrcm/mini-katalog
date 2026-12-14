import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verilerini sağlayan sınıf.
///
/// Gerçek bir API yerine assets/data/products.json dosyası okunur (JSON simülasyonu).
/// Veriler, eğitim amaçlı wantapi.com/products.php adresinden alınmıştır.
class ProductRepository {
  static const _path = 'assets/data/products.json';

  Future<List<Product>> fetchProducts() async {
    // Ağ isteği hissi vermek için kısa bir gecikme
    await Future.delayed(const Duration(milliseconds: 400));

    final raw = await rootBundle.loadString(_path);
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((item) => Product.fromJson(item as Map<String, dynamic>)).toList();
  }
}
