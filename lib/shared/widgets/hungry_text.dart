import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class HungryText extends StatelessWidget {
  const HungryText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hungry?",
      style: TextStyle(
        fontFamily: "LuckiestGuy",
        fontSize: AppSizes.f60,
        fontWeight: FontWeight.w400,
        color: AppColors.white,
      ),
    );
  }
}
