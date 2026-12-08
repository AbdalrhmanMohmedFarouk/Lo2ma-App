import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/cheekout/widgets/custom_dialog.dart';
import 'package:api/features/cheekout/widgets/custom_row.dart';
import 'package:api/features/cheekout/widgets/order_details.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/custom_text.dart';
import 'package:api/shared/widgets/price.dart';
import 'package:flutter/material.dart';

class CheekOutView extends StatelessWidget {
  const CheekOutView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool value = false;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: CustomText(
            text: "Order summary",
            color: Color(0xFF3C2F2F),
            size: AppSizes.f20,
            weight: FontWeight.bold,
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
          horizontal: AppSizes.w16,
            vertical: AppSizes.h12,
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
          OrderDetails(order: "16.48", taxes: "0.3", fees: "1.5", total: "18.19"),
              SizedBox(height: AppSizes.h67),
              Text(
                "Payment methods",
                style: TextStyle(
                  color: Color(0xFF3C2F2F),
                  fontSize: AppSizes.f20,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppSizes.h22),
              Container(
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
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppSizes.h20),
              Container(
                width: double.infinity,
                height: AppSizes.h80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSizes.r20),
                ),
                child: Row(
                  mainAxisAlignment: .spaceAround,
                  children: [
                    Image.asset(
                      'assets/images/visa.png',
                      width: AppSizes.w60,
                      height: AppSizes.h80,
                      fit: BoxFit.contain,
                    ),
                    Column(
                      children: [
                        Text(
                          "Debit card",
                          style: TextStyle(
                            color: Color(0xFF3C2F2F),
                            fontSize: AppSizes.f14,
                            fontFamily: "Roboto",
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: AppSizes.h10),
                        Text(
                          "3566 **** **** 0505",
                          style: TextStyle(
                            color: Color(0xFF808080),
                            fontSize: AppSizes.f14,
                            fontFamily: "Roboto",
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: AppSizes.w20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(AppSizes.r16),
                child: Row(
                  children: [
                    Checkbox(value: value, onChanged: (v) {}),
                    Text(
                      "Save card details for future payments",
                      style: TextStyle(
                        color: Color(0xFF808080),
                        fontSize: AppSizes.f16,
                        fontFamily: "Roboto",
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Row(
                children: [
                  Price(price: "18.19"),
                  Spacer(),
                  CustomElevatedButton(
                    text: "Pay Now",
                    onPressed: () {
                      showAdaptiveDialog(context: context, builder: (BuildContext context) {
                        return CustomDialog() ;
                      },);
                    },
                    width: AppSizes.w209,
                    height: AppSizes.h70,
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
