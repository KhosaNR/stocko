import 'package:flutter/material.dart';

import '../components/best_price_card.dart';
import '../mocks/mock_data.dart';
import '../models/price.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Price> bestPriceList = prices;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10.0),
            const Text('Stock List', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
            //const SizedBox(height: 8.0),
            ...bestPriceList.map((price) => Column(
                  children: [
                    BestPriceCard(price: price),
                    const SizedBox(height: 15.0),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
