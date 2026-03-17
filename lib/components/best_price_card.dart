import 'package:flutter/material.dart';
import 'package:input_quantity/input_quantity.dart';

import '../models/price.dart';
import '../utils/formatting.dart';
import 'best_price_heading.dart';
import 'buttons/buy_button.dart';

class BestPriceCard extends StatelessWidget {
  final Price price;
  const BestPriceCard({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: GestureDetector(
        onTap: () => {
          debugPrint('Card taaaaaaaaaaaaaped'),
        },
        child: Container(
          height: 150,
          alignment: Alignment.topCenter,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 73, 38, 148),
            gradient: const LinearGradient(colors: [
              Colors.teal,
              Color.fromARGB(255, 130, 152, 44),
            ]),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              BestPriceHeading(
                product: price.product,
              ),
              const SizedBox(
                height: 8.0,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.shop),
                        const SizedBox(width: 8.0),
                        Text(price.shop.name,
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color:
                                    Color.fromARGB(255, 255, 255, 255))),
                      ],
                    ),
                    Text(price.onSale ? 'Sale' : '',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orangeAccent)),
                    Text(formatCurrency(price.amount),
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255))),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 2.0, left: 8.0, right: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${price.quantity} for ${price.amount}',
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255))),
                    Text(formatDateTime(price.endOfPrice, 'd/MMM/yyyy'),
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 255, 255, 255))),
                    BuyButton(
                      price: price,
                      onBuy: () {},
                      onRemove: () {},
                      onChangeQuantity: (val) {},
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
