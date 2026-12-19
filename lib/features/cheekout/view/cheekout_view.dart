import 'package:api/core/utils/app_sizes.dart';
import 'package:api/features/cheekout/widgets/custom_dialog.dart';
import 'package:api/features/cheekout/widgets/order_details.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:api/shared/widgets/custom_text.dart';
import 'package:api/shared/widgets/price.dart';
import 'package:flutter/material.dart';

class CheekOutView extends StatefulWidget {
  const CheekOutView({super.key});

  @override
  State<CheekOutView> createState() => _CheekOutViewState();
}

class _CheekOutViewState extends State<CheekOutView> {
  String? selectedPayment = "cash";
  bool saveCard = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: CustomText(
            text: "Order summary",
            color: const Color(0xFF3C2F2F),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderDetails(
                order: "16.48",
                taxes: "0.3",
                fees: "1.5",
                total: "18.19",
              ),

              SizedBox(height: AppSizes.h67),

              Text(
                "Payment methods",
                style: TextStyle(
                  color: const Color(0xFF3C2F2F),
                  fontSize: AppSizes.f20,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: AppSizes.h22),

              // Cash on Delivery
              ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.w12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.r20),
                ),
                tileColor: selectedPayment == "cash"
                    ? const Color(0xFF3C2F2F)
                    : Colors.white,
                onTap: () {
                  setState(() {
                    selectedPayment = "cash";
                  });
                },
                titleAlignment: ListTileTitleAlignment.center,
                leading: Image.asset(
                  'assets/images/dollar.png',
                  width: AppSizes.w60,
                  height: AppSizes.h80,
                  fit: BoxFit.contain,
                ),
                title: Text(
                  "Cash on Delivery",
                  style: TextStyle(
                    color: selectedPayment == "cash"
                        ? Colors.white
                        : const Color(0xFF3C2F2F),
                    fontSize: AppSizes.f16,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Radio<String>(
                  value: "cash",
                  groupValue: selectedPayment,
                  activeColor: Colors.green,
                  onChanged: (value) {
                    setState(() {
                      selectedPayment = value;
                    });
                  },
                ),
              ),

              SizedBox(height: AppSizes.h20),

              // Debit Card
              ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSizes.w12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.r20),
                ),
                tileColor: selectedPayment == "visa"
                    ? const Color(0xFF3C2F2F)
                    : Colors.white,
                onTap: () {
                  setState(() {
                    selectedPayment = "visa";
                  });
                },
                leading: Image.asset(
                  'assets/images/visa.png',
                  width: AppSizes.w60,
                  height: AppSizes.h60,
                  fit: BoxFit.contain,
                ),
                title: Text(
                  "Debit card",
                  style: TextStyle(
                    color: selectedPayment == "visa"
                        ? Colors.white
                        : const Color(0xFF3C2F2F),
                    fontSize: AppSizes.f14,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  "3566 **** **** 0505",
                  style: TextStyle(
                    color: selectedPayment == "visa"
                        ? Colors.white70
                        : const Color(0xFF808080),
                    fontSize: AppSizes.f14,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Radio<String>(
                  value: "visa",
                  groupValue: selectedPayment,
                  activeColor: Colors.green,
                  onChanged: (value) {
                    setState(() {
                      selectedPayment = value;
                    });
                  },
                ),
              ),

              // Save Card
              Padding(
                padding: EdgeInsets.all(AppSizes.r16),
                child: Row(
                  children: [
                    Checkbox(
                      value: saveCard,
                      activeColor: Colors.green,
                      onChanged: (value) {
                        setState(() {
                          saveCard = value ?? false;
                        });
                      },
                    ),
                    Expanded(
                      child: Text(
                        "Save card details for future payments",
                        style: TextStyle(
                          color: const Color(0xFF808080),
                          fontSize: AppSizes.f16,
                          fontFamily: "Roboto",
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              Row(
                children: [
                  Price(price: "18.19"),
                  const Spacer(),
                  CustomElevatedButton(
                    text: "Pay Now",
                    onPressed: () {
                      showAdaptiveDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return CustomDialog();
                        },
                      );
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
