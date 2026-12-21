import 'package:flutter/material.dart';

///////////////////////////////////////////////////////////////
/// ORDER ITEM ROW
///////////////////////////////////////////////////////////////
class OrderItemRow extends StatelessWidget {
  final String title;
  final String qty;
  final String price;
  final bool isTotal;
  final bool isUrgent;

  const OrderItemRow({
    super.key,
    required this.title,
    required this.qty,
    required this.price,
    this.isTotal = false,
    this.isUrgent = false, // 👈 جديد
  });
  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isTotal ? 18 : 16,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
      color: isTotal ? const Color(0xFF0274C6) : Colors.black,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          /// 🟢 Title + urgent icon
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: style,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                if (isUrgent) ...[
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.red,
                    size: 18,
                  ),
                ],
              ],
            ),
          ),

          /// 🔢 Quantity
          Expanded(flex: 1, child: Text(qty, textAlign: TextAlign.center)),

          if (price.isNotEmpty)
            Expanded(
              flex: 2,
              child: Text(price, style: style, textAlign: TextAlign.end),
            ),
        ],
      ),
    );
  }

  /*@override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isTotal ? 18 : 16,
      fontWeight:
      isTotal ? FontWeight.bold : FontWeight.normal,
      color:
      isTotal ? const Color(0xFF0274C6) : Colors.black,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Text(title, style: style),

                    if (isUrgent) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: Colors.red,
                        size: 18,
                      ),
                    ],
                  ],
                ),
              ),
              Text(qty),
              Text(price, style: style),
            ],
          ),
          /*Text(title, style: style),*/
          Text(qty),
          Text(price, style: style),
        ],
      ),
    );
  }*/
}
