import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:ticket_gateway/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(TSize.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //text Heading
            Text(
              "Forget password",
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            SizedBox(height: TSize.spaceBtwItems),
            Text(
              "Dont't worry people can forget too, enter your email and we will send you a password reset link.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: TSize.spaceBtwSections * 2),

            //input field
            TextFormField(
              decoration: InputDecoration(
                labelText: "email",
                prefixIcon: Icon(Iconsax.direct_right),
              ),
            ),

            //button
            SizedBox(height: TSize.spaceBtwSections),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.to(() => ResetPassword()),
                child: Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
