import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/cart/widgets/custom_card_details.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/price.dart';
import 'package:flutter/material.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  int count = 1;

  void onAdd() {
    setState(() {
      count++;
    });
  }

  void onSub() {
    setState(() {
      if (count < 0) {
        return;
      } else {
        count--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.w15,
            vertical: AppSizes.h35,
          ),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomCardDetails(
                        number: count,
                        mealName: "Hamburger",
                        mealDetails: "Veggie Burger",
                        mealImage: "assets/images/test.png",
                        onAdd: onAdd,
                        onSub: onSub,
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: AppSizes.h20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Price(price: "44"),
                  CustomElevatedButton(
                    text: "Checkout",
                    width: AppSizes.w200,
                    height: AppSizes.h70,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
