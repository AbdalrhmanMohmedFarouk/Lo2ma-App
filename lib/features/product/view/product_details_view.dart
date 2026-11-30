import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/auth/widgets/custom_elevated_button_auth.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/price.dart';
import 'package:api/features/product/widgets/spicy_slider.dart';
import 'package:api/features/product/widgets/topping_list.dart';
import 'package:flutter/material.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double sliderValue = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: EdgeInsets.all(AppSizes.r5),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    "assets/images/productDetails.png",
                    width: AppSizes.w218,
                  ),
                  Column(
                    children: [
                      SpicySlider(
                        sliderValue: sliderValue,
                        onChange: (double value) {
                          setState(() {
                            sliderValue = value;
                            print(value);
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: AppSizes.h20),
              Padding(
                padding: EdgeInsets.only(
                  left: AppSizes.w20,
                  right: AppSizes.w20,
                  bottom: AppSizes.h30,
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    ToppingList(
                      title: "Toppings",
                      numberOfItems: 6,
                      name: "Tomato",
                      image: "assets/images/tomato.png",
                    ),
                    SizedBox(height: AppSizes.h45),
                    ToppingList(
                      title: "Side options",
                      numberOfItems: 6,
                      name: "Tomato",
                      image: "assets/images/tomato.png",
                    ),
                    SizedBox(height: AppSizes.h60),
                    Row(
                      children: [
                        Price(price: "18.19"),
                        Spacer(),
                        CustomElevatedButton(
                          text: "Add To Cart",
                          width: AppSizes.w200,
                          height: AppSizes.h70,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
