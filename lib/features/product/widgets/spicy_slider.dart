import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class SpicySlider extends StatefulWidget {
  const SpicySlider({
    super.key,
    required this.sliderValue,
    required this.onChange,
  });

  final double sliderValue;

  final ValueChanged<double> onChange;

  @override
  State<SpicySlider> createState() => _SpicySliderState();
}

class _SpicySliderState extends State<SpicySlider> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Customize Your Burger \nto Your Tastes. Ultimate \nExperience",
          style: TextStyle(
            fontFamily: "Roboto",
            fontSize: AppSizes.f14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF3C2F2F),
          ),
        ),
        Slider(
          activeColor: AppColors.primary,
          inactiveColor: Colors.grey.shade300,
          value: widget.sliderValue,
          onChanged: widget.onChange,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("🥶"),
            SizedBox(width: AppSizes.w120),
            Text("🌶️"),
          ],
        ),
      ],
    );
  }
}
