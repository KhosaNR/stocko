import 'package:uuid/uuid.dart';

class Shop{
  String name;
  String id;

  Shop({required this.name}) : id = Namespace.nil.value;
}