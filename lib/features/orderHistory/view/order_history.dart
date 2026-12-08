import 'package:api/core/utils/app_sizes.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class OrderHistory extends StatelessWidget {
  const OrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.w6,vertical: AppSizes.h25),
          child: ListView.builder(
            itemCount: 3,
            itemBuilder: (context, index) {
              return Card(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.w25,vertical:AppSizes.h8),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Image.asset(
                                "assets/images/test.png",
                                width: AppSizes.w100,
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              CustomText(
                                text: "Hamburger",
                                color: Colors.black,
                                size: AppSizes.f12,
                                weight: FontWeight.w400,
                              ),CustomText(
                                text: "Qty : X3",
                                color: Colors.black,
                                size: AppSizes.f12,
                                weight: FontWeight.w400,
                              ),CustomText(
                                text: "Price : 20\$",
                                color: Colors.black,
                                size: AppSizes.f12,
                                weight: FontWeight.w400,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: AppSizes.h20,),
                      CustomElevatedButton(text: "Re Buy",color: Colors.grey.shade600, width: double.infinity, onPressed:(){} )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
