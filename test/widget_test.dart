import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart.dart';
import 'package:mini_katalog/utils/format.dart';

void main() {
  const sample = Product(
    id: 1,
    name: 'Test Ürün',
    tagline: 'Deneme',
    description: 'Açıklama',
    price: 1099,
    currency: 'USD',
    category: 'Mac',
    image: 'assets/images/macbook.png',
    specs: {'chip': 'M2'},
  );

  test('Product fromJson / toJson aynı veriyi korur', () {
    final copy = Product.fromJson(sample.toJson());
    expect(copy.name, sample.name);
    expect(copy.price, sample.price);
    expect(copy.specs['chip'], 'M2');
  });

  test('Sepet adet ve toplamı doğru hesaplar', () {
    final c = Cart();
    c.add(sample);
    c.add(sample);
    expect(c.totalCount, 2);
    expect(c.totalPrice, 2198);
    c.decrease(sample);
    expect(c.quantityOf(sample), 1);
    c.decrease(sample);
    expect(c.isEmpty, isTrue);
  });

  test('Fiyat biçimlendirme', () {
    expect(formatPrice(99), '\$99');
    expect(formatPrice(1099), '\$1,099');
    expect(formatPrice(3499), '\$3,499');
  });

  testWidgets('Ana sayfa açılır ve başlık görünür', (tester) async {
    await tester.pumpWidget(const MiniKatalogApp());
    expect(find.text('Keşfet'), findsOneWidget);
    // Ürün yükleme gecikmesinin (400 ms) tamamlanmasını bekle
    await tester.pump(const Duration(milliseconds: 500));
  });
}
