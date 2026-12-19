
import 'package:api/core/constants/app_colors.dart';
import 'package:api/core/utils/app_sizes.dart';
import 'package:api/shared/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: AppSizes.w30,
        vertical: AppSizes.h20,
      ),
      child: Container(
        padding: EdgeInsets.all(AppSizes.r16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSizes.r20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: AppSizes.h10),

            CircleAvatar(
              backgroundColor: AppColors.primary,
              radius: 44,
              child: Icon(
                Icons.check,
                color: const Color(0xFFFFF9F9),
                size: AppSizes.r60,
              ),
            ),

            SizedBox(height: AppSizes.h10),

            Text(
              "Success !",
              style: TextStyle(
                color: const Color(0xFF08431D),
                fontSize: AppSizes.f30,
                fontFamily: "Poppins",
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: AppSizes.h15),

            Text(
              "Your payment was successful.\n"
                  "A receipt for this purchase has\n"
                  "been sent to your email.",
              style: TextStyle(
                color: const Color(0xFFBCBBBB),
                fontSize: AppSizes.f14,
                fontFamily: "Roboto",
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: AppSizes.h10),
          CustomElevatedButton(text: "Close", onPressed: (){
            Navigator.pop(context);
          },width: AppSizes.w200,)
          ],
        ),
      ),
    );
  }
}

//*Scaffold(
//       backgroundColor: Color(0xFFBCBBBB),
//       body: Center(
//         child: Column(
//           crossAxisAlignment: .center,
//           mainAxisAlignment: .center,
//           children: [
//             Container(
//               width: AppSizes.w340,
//               height: AppSizes.h400,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(AppSizes.r20),
//                 color: Color(0xFFFFF9F9),
//               ),
//               child: Column(
//                 children: [
//                   SizedBox(height: AppSizes.h26,),
//                   Container(
//                     width: AppSizes.w90,
//                     height: AppSizes.h90,
//                     decoration: BoxDecoration(
//                       color: AppColors.primary,
//                       shape: BoxShape.circle
//                     ),
//
//                   ),
//                   SizedBox(height: AppSizes.h20,),
//                   Text(
//                     "Success !",
//                     style: TextStyle(
//                       color: Color(0xFF08431D),
//                       fontSize: AppSizes.f30,
//                       fontFamily: "Poppins",
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ), SizedBox(height: AppSizes.h6,),
//                   Text(
//                     "Your payment was successful.\nA receipt for this purchase has\nbeen sent to your email.",
//                     style: TextStyle(
//                       color: Color(0xFFBCBBBB),
//                       fontSize: AppSizes.f14,
//                       fontFamily: "Roboto",
//                       fontWeight: FontWeight.w400,
//                     ),
//                     textAlign: TextAlign.center,
//                   ), SizedBox(height: AppSizes.h52,),
//                   CustomElevatedButton(text: "Go Back", onPressed: (){},width: AppSizes.w220,height: AppSizes.h60,)
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );*//
