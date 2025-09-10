import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:ticket_gateway/common/styles/spacing_style.dart';
import 'package:ticket_gateway/features/authentication/screens/login/login.dart';
import 'package:ticket_gateway/utils/constants/image_strings.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';


class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight*2,
          child: Column(
            children: [
                 ///images
              Lottie.asset(
                TImages.successVerify,
                width: THelperFunctions.screenHeight() * 0.6,
              ),

              SizedBox(height: TSize.spaceBtwSections),

              ///Title
              Text(
                "Your account successfully created!",
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwItems),


              Text(
                "Welcome to Ticket Gateway: Your Account is Created, Unleash the Joy of Seamless Online Experience!",
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwSections),


              //button

               SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ()=> Get.to(()=>LoginScreen()),
                  child: Text("Contiune"),
                ),
              ),

          
          
            ],
          
          ),
        ),
      ),
    );
  }
}