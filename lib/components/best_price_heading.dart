import 'package:flutter/material.dart';
import 'package:input_quantity/input_quantity.dart';

import '../models/product.dart';

class BestPriceHeading extends StatefulWidget {
  final Product product;
  const BestPriceHeading({super.key, required this.product});

  @override
  State<BestPriceHeading> createState() => _BestPriceHeadingState();
}

class _BestPriceHeadingState extends State<BestPriceHeading> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color.fromARGB(255, 227, 230, 232),
      surfaceTintColor: const Color.fromARGB(255, 72, 22, 180),
      elevation: 5.0,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 50.0,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  widget.product.name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text('stock'),
                  const SizedBox(width: 8.0,),
                  InputQty(
                    decimalPlaces: 0,
                    maxVal: 100,
                    initVal: widget.product.stock,
                    minVal: 0,
                    steps: 1,
                    decoration: const QtyDecorationProps(
                        isBordered: false,
                        borderShape: BorderShapeBtn.circle,
                        btnColor: Color.fromARGB(255, 166, 125, 1),
                        width: 5),
                    onQtyChanged: (val) {
                      setState(() {
                        widget.product.stock = val.truncate();
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
