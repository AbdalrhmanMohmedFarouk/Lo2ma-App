import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:flutter/material.dart';

class FoodList extends StatefulWidget {
  FoodList({super.key, required this.foodCategory, required this.selectedItem});
  late List<String> foodCategory;
   int selectedItem;
  @override
  State<FoodList> createState() => _FoodListState();
}

class _FoodListState extends State<FoodList> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.foodCategory.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                widget.selectedItem = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: AppSizes.w4),
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.w28,
                vertical: AppSizes.h16,
              ),
              height: AppSizes.h50,
              decoration: BoxDecoration(
                color: widget.selectedItem == index
                    ? AppColors.primary
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(AppSizes.r22),
              ),
              child: Center(
                child: Text(
                  widget.foodCategory[index],
                  style: TextStyle(
                    fontFamily: "Poppins",
                    fontSize: AppSizes.f16,
                    fontWeight: FontWeight.w500,
                    color: widget.selectedItem == index
                        ? const Color(0xFFF5F5F5)
                        : const Color(0xFF6A6A6A),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
