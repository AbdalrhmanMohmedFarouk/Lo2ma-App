import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/cart/widgets/custom_icon_button.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomCardDetails extends StatelessWidget {
  const CustomCardDetails({super.key, required this.mealName, required this.mealDetails, required this.mealImage, this.number, required this.onAdd, required this.onSub});

  final String mealName;
  final String mealDetails;
  final String mealImage;
  final int? number;
  final VoidCallback onAdd;
  final VoidCallback onSub;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSizes.h185,
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.r13),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.w28,
                vertical: AppSizes.h18,
              ),
              child: Column(
                children: [
                  Image.asset(mealImage, width: AppSizes.w100),
                  CustomText(
                    fontFamily: "Roboto",
                    text: mealName,
                    color: Color(0xFF3C2F2F),
                    size: AppSizes.f16,
                    weight: FontWeight.w600,
                  ),
                  CustomText(
                    fontFamily: "Roboto",
                    text: mealDetails,
                    color: Color(0xFF3C2F2F),
                    size: AppSizes.f16,
                    weight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.w28,
                vertical: AppSizes.h18,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CustomIconButton(icon: Icons.remove, onPressed: onSub),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSizes.w10),
                        child: Text(number?.toString() ?? "0"),
                      ),
                      CustomIconButton(icon: Icons.add, onPressed: onAdd),
                    ],
                  ),
                  SizedBox(height: AppSizes.h42),
                  CustomElevatedButton(
                    text: "Remove",
                    width: AppSizes.w154,
                    height: AppSizes.h42,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
