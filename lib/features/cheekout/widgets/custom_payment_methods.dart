import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class CustomPaymentMethods extends StatelessWidget {
  const CustomPaymentMethods({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppSizes.h80,
      decoration: BoxDecoration(
        color: Color(0xFF3C2F2F),
        borderRadius: BorderRadius.circular(AppSizes.r20),
      ),
      child: Row(
        mainAxisAlignment: .spaceAround,
        children: [
          Image.asset(
            'assets/images/dollar.png',
            width: AppSizes.w60,
            height: AppSizes.h80,
            fit: BoxFit.contain,
          ),
          Text(
            "Cash on Delivery",
            style: TextStyle(
              color: Colors.white,
              fontSize: AppSizes.f20,
              fontFamily: "Roboto",
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(
            width: AppSizes.w20,
            decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle
            ),
          ),
        ],
      ),
    );
  }
}
