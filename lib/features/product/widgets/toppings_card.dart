import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class ToppingsCard extends StatelessWidget {
  const ToppingsCard({
    super.key,
    required this.name,
    required this.image,
    required this.onPressed,
  });

  final String name;
  final String image;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.w85,
      height: AppSizes.h100,
      decoration: BoxDecoration(
        color: const Color(0xff3B2D2D),
        borderRadius: BorderRadius.circular(AppSizes.r15),
      ),
      child: Stack(
        children: [
          Container(
            height: AppSizes.h60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSizes.r15),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.r15),
              child: Image.asset(
                image,
                width: AppSizes.w85,
                height: AppSizes.h60,
                fit: BoxFit.contain,
              ),
            ),
          ),

          Positioned(
            bottom: 8,
            left: 7,
            child: Text(
              name,
              style: TextStyle(color: Colors.white, fontSize: AppSizes.f11),
            ),
          ),

          Positioned(
            bottom: AppSizes.h7,
            right: AppSizes.w7,
            child: Container(
              width: AppSizes.w22,
              height: AppSizes.h22,
              decoration: const BoxDecoration(
                color: Color(0xffF32640),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(Icons.add, color: Colors.white, size: AppSizes.r18),
                onPressed: onPressed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
