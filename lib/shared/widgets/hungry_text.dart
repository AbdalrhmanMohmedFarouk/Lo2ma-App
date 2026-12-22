import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class HungryText extends StatelessWidget {
  const HungryText({
    super.key,
    this.sColor=AppColors.primary,
    this.isLogin = false,
    this.isSignUp = false,
  });
  final Color sColor;
  final bool isLogin;
  final bool isSignUp;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .center,
      children: [
        Text(
          "Hungry?",
          style: TextStyle(
            fontFamily: "LuckiestGuy",
            fontSize: AppSizes.f60,
            fontWeight: FontWeight.w400,
            color:
               sColor,
          ),
        ),

        if (isSignUp)
          Text(
            "Welcome To LO2MA Food App",
            style: TextStyle(
              fontFamily: "LuckiestGuy",
              fontSize: AppSizes.f12,
              fontWeight: FontWeight.w400,
              color: AppColors.primary,
            ),
          ),

        if (isLogin)
          Text(
            "Welcome Back To LO2MA Food App",
            style: TextStyle(
              fontFamily: "LuckiestGuy",
              fontSize: AppSizes.f12,
              fontWeight: FontWeight.w400,
              color: AppColors.white,
            ),
          ),
      ],
    );
  }
}
