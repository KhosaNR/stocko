import 'package:uuid/uuid.dart';

import 'price.dart';

class ShoppingItem {
  String id;
  int quantity;
  Price price;

  ShoppingItem({required this.quantity, required this.price}) : id = Namespace.nil.value;

}