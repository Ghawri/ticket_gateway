import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';

import 'package:ticket_gateway/features/authentication/screens/login/login.dart';
import 'package:ticket_gateway/utils/constants/image_strings.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: ()=> Get.back(), icon: const Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSize.defaultSpace),
          child: Column(
            children: [
      ///images
              Image.asset(
                TImages.emailVerify,
                width: THelperFunctions.screenHeight() * 0.6,
              ),

              SizedBox(height: TSize.spaceBtwSections),

              ///Title
              Text(
                "Password Reset Email Sent",
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwItems),


              Text(
                "Your Account Security is our priority! we've sent you a secure link to safely change your password and keep your account protected",
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwSections),


              //button

               SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ()=> Get.to(()=>LoginScreen()),
                  child: Text("Done"),
                ),
              ),

              TextButton(
                  onPressed: (){},
                  child: Text("Resend"),
                ),
            ],
          ),
        
        ),

      
      ),

    );

  }
}