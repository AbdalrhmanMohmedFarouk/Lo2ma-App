import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/product/widgets/custom_text_product.dart';
import 'package:flutter/material.dart';

class Price extends StatelessWidget {
  const Price({super.key, required this.price});
  final String price ;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        CustomTextProduct(
          text: "Total",
          fontSize: AppSizes.f18,
          color: Color(0xFF3C2F2F),
        ),
        Row(
          children: [
            Text(
              "\$",
              style: TextStyle(
                fontFamily: "Roboto",
                fontSize: AppSizes.f32,
                fontWeight: FontWeight.w400,
                color: AppColors.primary,
              ),
            ),
            Text(
              price,
              style: TextStyle(
                fontFamily: "Roboto",
                fontSize: AppSizes.f32,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
