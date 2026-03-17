import 'package:uuid/uuid.dart';

import 'product.dart';
import 'shop.dart';

class Price{
  String id;
  Product product;
  double amount;
  Shop shop;
  int quantity;
  bool isBulk;
  bool onSale;
  DateTime? startOfPrice;
  DateTime? endOfPrice;

  Price({required this.product, required this.amount, required this.shop, required this.quantity, this.isBulk = false, this.onSale = false, required this.startOfPrice, required this.endOfPrice}): id = Namespace.nil.value;
}