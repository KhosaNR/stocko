import 'dart:math';

import '../models/price.dart';
import '../models/product.dart';
import '../models/shop.dart';

final List<Product> products = [
  Product(name: 'Milk', stock: 2, buy: true),
  Product(name: 'Bread', stock: 0, buy: true),
  Product(name: 'Eggs', stock: 12, buy: false),
  Product(name: 'Cheese', stock: 1, buy: true),
  Product(name: 'Apples', stock: 5, buy: false),
  Product(name: 'Bananas', stock: 7, buy: false),
  Product(name: 'Chicken', stock: 1, buy: true),
  Product(name: 'Beef', stock: 2, buy: true),
  Product(name: 'Pasta', stock: 4, buy: false),
  Product(name: 'Rice', stock: 3, buy: false),
];

final List<Shop> shops = [
  Shop(name: 'Spar'),
  Shop(name: 'Pick n Pay'),
  Shop(name: 'Checkers'),
  Shop(name: 'Woolworths'),
  Shop(name: 'Food Lovers Market'),
  Shop(name: 'Coles'),
  Shop(name: 'Woolworths NZ'),
  Shop(name: 'Countdown'),
  Shop(name: 'Pak\'n Save'),
  Shop(name: 'FreshChoice'),
];

final List<Price> prices = [
  Price(
    product: products[0],
    amount: 19.99,
    shop: shops[0],
    quantity: 1,
    onSale: false,
    startOfPrice: null,
    endOfPrice: null,
  ),
  Price(
    product: products[1],
    amount: 84.99,
    shop: shops[1],
    quantity: 1,
    onSale: true,
    startOfPrice: DateTime.now().subtract(const Duration(days: 3)),
    endOfPrice: DateTime.now().add(const Duration(days: 2)),
  ),
  // ... (create more prices for remaining products and shops)
];

// Function to generate more prices (optional)
void generateMorePrices() {
  for (var product in products) {
    for (var shop in shops) {
      prices.add(Price(
        product: product,
        amount: Random().nextDouble() * 1000,
        shop: shop,
        quantity: Random().nextInt(5) + 1, // Random quantity between 1 and 5
        onSale: Random().nextBool(),
        startOfPrice: Random().nextBool() ? DateTime.now().subtract(Duration(days: Random().nextInt(7))) : null,
        endOfPrice: Random().nextBool() && prices.last.startOfPrice != null ? DateTime.now().add(Duration(days: Random().nextInt(7))) : null,
      ));
    }
  }
}