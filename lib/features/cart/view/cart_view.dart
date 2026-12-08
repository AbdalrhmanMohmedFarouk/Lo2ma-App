import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/cart/widgets/custom_card_details.dart';
import 'package:api/features/cheekout/view/cheekout_view.dart';
import 'package:api/features/orderHistory/view/order_history.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/price.dart';
import 'package:flutter/material.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  int itemCount = 20;
  late List<int> quantities;

  @override
  void initState() {
    quantities = List.generate(20, (_) => 1);
    super.initState();
  }

  void onAdd(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  void onSub(int index) {
    setState(() {
      if (quantities[index] > 1) {
        quantities[index]--;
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
                  itemCount: quantities.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomCardDetails(
                        number: quantities[index],
                        mealName: "Hamburger",
                        mealDetails: "Veggie Burger",
                        mealImage: "assets/images/test.png",
                        onAdd: () => onAdd(index),
                        onSub: () => onSub(index),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: AppSizes.h20),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppSizes.r30),
                    topRight: Radius.circular(AppSizes.r30),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Price(price: "44"),
                    CustomElevatedButton(
                      text: "Checkout",
                      width: AppSizes.w200,
                      height: AppSizes.h70,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return CheekOutView();
                            },
                          ),
                        );
                      },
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
