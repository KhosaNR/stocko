import 'package:flutter/material.dart';
import 'package:input_quantity/input_quantity.dart';

import '../../models/price.dart';

class BuyButton extends StatefulWidget {
  const BuyButton({
    super.key,
    required this.price, required this.onBuy, required this.onRemove, required this.onChangeQuantity,
  });

  final Price price;
  final Function() onBuy;
  final Function() onRemove;
  final Function(int) onChangeQuantity;

  @override
  State<BuyButton> createState() => _BuyButtonState();
}

class _BuyButtonState extends State<BuyButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          widget.onBuy();
        });
      },
      child: Row(
        children: [
          Text(widget.price.product.buy ? 'Buy' : 'Buy'),
          if (widget.price.product.buy) const SizedBox(width: 4.0),
          if (widget.price.product.buy)
            InputQty(
              decimalPlaces: 0,
              maxVal: 100,
              initVal: widget.price.quantity,
              minVal: 0,
              steps: 1,
              decoration: const QtyDecorationProps(
                  isBordered: false,
                  borderShape: BorderShapeBtn.circle,
                  btnColor: Color.fromARGB(255, 166, 125, 1),
                  width: 3,
                  // minusButtonConstrains: BoxConstraints(maxWidth: 10, minWidth: 10),
                  // plusButtonConstrains: BoxConstraints(maxWidth: 10, maxHeight: 10), 
                  ),
              onQtyChanged: (val) {
                setState(() {
                  widget.onChangeQuantity(val);
                });
              },
            ),
        ],
      ),
    );
  }
}
