import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ticket_gateway/common/widgets/success_screen/success_screen.dart';
import 'package:ticket_gateway/features/authentication/screens/login/login.dart';
import 'package:ticket_gateway/utils/constants/image_strings.dart';

import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(LoginScreen()),
            icon: Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSize.defaultSpace),
          child: Column(
            children: [
              ///images
              Image(
                image: AssetImage(TImages.emailVerify),
                width: THelperFunctions.screenHeight() * 0.6,
              ),

              SizedBox(height: TSize.spaceBtwSections),

              ///Title
              Text(
                "Verify your email address",
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwItems),

              Text(
                "dummeymail@gmail.com",
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwItems),

              Text(
                "Congratulations! Your Account Awaits: Verify Your Email to Start Experience a World of Events to create memories.",
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSize.spaceBtwSections),

              ///button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ()=>Get.to(()=>SuccessScreen()),
                  child: Text("Contiune"),
                ),
              ),

               SizedBox(height: TSize.spaceBtwItems),

               TextButton(onPressed: (){}, child: Text("Resend email")),

            ],
          ),
        ),
      ),
    );
  }
}
