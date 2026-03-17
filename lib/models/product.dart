import 'package:uuid/uuid.dart';

class Product{
  String id;
  String name;
  int stock;
  bool buy;

  Product({required this.name, required this.stock, required this.buy}): id = Namespace.nil.value;
}