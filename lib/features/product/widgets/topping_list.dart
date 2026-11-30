import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/product/widgets/custom_text_product.dart';
import 'package:flutter/material.dart';

import 'toppings_card.dart';

class ToppingList extends StatelessWidget {
  const ToppingList({
    super.key,
    required this.title,
    required this.numberOfItems,
    required this.name,
    required this.image,
  });

  final String title;
  final int numberOfItems;
  final String name;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomTextProduct(
          text: title,
          fontSize: AppSizes.f18,
          color: Color(0xFF3C2F2F),
        ),
        SizedBox(height: AppSizes.h10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(numberOfItems, (index) {
              return Padding(
                padding: EdgeInsets.only(right: AppSizes.h8),
                child: ToppingsCard(name: name, image: image, onPressed: () {}),
              );
            }),
          ),
        ),
      ],
    );
  }
}
