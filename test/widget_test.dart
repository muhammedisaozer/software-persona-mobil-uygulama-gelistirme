import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/models/cart.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/theme/app_theme.dart';

void main() {
  final json = {
    'id': 1,
    'name': 'Air Jordan 1',
    'brand': 'Nike',
    'category': 'Ayakkabı',
    'tagline': 'Efsane',
    'description': 'Açıklama',
    'price': 4999.9,
    'rating': 4.8,
    'stock': 7,
    'image': 'assets/images/air_jordan_1.webp',
    'specs': {'Taban': 'Kauçuk'},
  };

  test('Product fromJson / toJson', () {
    final product = Product.fromJson(json);
    expect(product.name, 'Air Jordan 1');
    expect(product.price, 4999.9);
    expect(product.inStock, isTrue);
    expect(product.toJson()['specs'], {'Taban': 'Kauçuk'});
  });

  test('Sepete ekleme, azaltma ve toplam', () {
    final cart = Cart.instance..clear();
    final product = Product.fromJson(json);
    cart.add(product);
    cart.add(product);
    expect(cart.itemCount, 2);
    expect(cart.totalPrice, closeTo(9999.8, 0.001));
    cart.decrease(product);
    cart.decrease(product);
    expect(cart.isEmpty, isTrue);
  });

  test('Fiyat formatı', () {
    expect(formatPrice(4999.9), '4.999,90 ₺');
    expect(formatPrice(189.9), '189,90 ₺');
    expect(formatPrice(12345.5), '12.345,50 ₺');
  });
}
