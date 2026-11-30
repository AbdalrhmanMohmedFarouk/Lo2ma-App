import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/product/view/product_details_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.name,
    required this.description,
    required this.image,
    required this.rate,
  });

  final String name;
  final String description;
  final String image;
  final String rate;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.w185,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (BuildContext context) {
            return ProductDetailsView();
          }));
        },
        child: Card(
          color: Colors.white,
          shadowColor: Colors.grey,
          elevation: 3,
          child: Center(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Center(
                  child: Image.asset(
                    image,
                    width: AppSizes.w170,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(AppSizes.r8),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontFamily: "Roboto",
                          fontSize: AppSizes.f16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF3C2F2F),
                        ),
                      ),
                      Text(
                        description,
                        style: TextStyle(
                          fontFamily: "Roboto",
                          fontSize: AppSizes.f16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF3C2F2F),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: .start,
                        children: [
                          Icon(Icons.star_rate_sharp, color: Colors.yellow),
                          SizedBox(width: AppSizes.w4),
                          Text(
                            rate,
                            style: TextStyle(
                              fontFamily: "Roboto",
                              fontSize: AppSizes.f16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF3C2F2F),
                            ),
                          ),
                          Spacer(),
                          Icon(CupertinoIcons.heart, color: AppColors.primary,),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
