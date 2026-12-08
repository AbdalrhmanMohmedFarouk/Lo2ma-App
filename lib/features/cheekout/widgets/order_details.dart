import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/cheekout/widgets/custom_row.dart';
import 'package:flutter/material.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key, required this.order, required this.taxes, required this.fees, required this.total});
final String order,taxes,fees,total;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        SizedBox(height: AppSizes.h20),
        CustomRow(text: "Order", price: "\$""$order"),
        SizedBox(height: AppSizes.h10),
        CustomRow(text: "Taxes", price: "\$""$taxes"),
        SizedBox(height: AppSizes.h10),
        CustomRow(text: "Delivery fees", price: "\$""$fees"),
        SizedBox(height: AppSizes.h8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
          child: Divider(),
        ),
        SizedBox(height: AppSizes.h24),
        CustomRow(
          text: "Total:",
          price: "\$""$total",
          color: Color(0xFF3C2F2F),
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: AppSizes.h20),
        CustomRow(
          text: "Estimated delivery time:",
          anotherText: "15 - 30 mins",
          color: Color(0xFF3C2F2F),
        ),
      ],
    );
  }
}
