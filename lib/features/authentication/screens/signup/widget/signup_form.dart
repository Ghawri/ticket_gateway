
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:ticket_gateway/common/widgets/login_signup/form_divider.dart';
import 'package:ticket_gateway/common/widgets/login_signup/social_button.dart';
import 'package:ticket_gateway/features/authentication/screens/signup/verify_email.dart';
import 'package:ticket_gateway/features/authentication/screens/signup/widget/terms_condition_checkbox.dart';

import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';

class TSignupform extends StatelessWidget {
  const TSignupform({
    super.key,
    
  });



  @override
  Widget build(BuildContext context) {
        final dark = THelperFunctions.isDarkMode(context);
    return Form(
      child: Column(
        children: [
          // First name and last name
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  decoration: const InputDecoration(
                    labelText: "First Name",
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
    
              SizedBox(width: TSize.spaceBtwInputFields),
    
              Expanded(
                child: TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Last Name",
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
    
          SizedBox(height: TSize.spaceBtwInputFields),
    
          //Username
          TextFormField(
            decoration: const InputDecoration(
              labelText: "Username",
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          SizedBox(height: TSize.spaceBtwInputFields),
    
          //E-mail
          TextFormField(
            decoration: const InputDecoration(
              labelText: "E-mail",
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),
          SizedBox(height: TSize.spaceBtwInputFields),
    
          //Phone Number
          TextFormField(
            decoration: const InputDecoration(
              labelText: "Phone Number",
              prefixIcon: Icon(Iconsax.user),
            ),
          ),
          SizedBox(height: TSize.spaceBtwInputFields),
    
          //password
          TextFormField(
            decoration: const InputDecoration(
              labelText: "Password",
              prefixIcon: Icon(Iconsax.user),
              suffixIcon: Icon(Iconsax.eye_slash),
            ),
          ),
          SizedBox(height: TSize.spaceBtwSections),
    
          //Term And Condition
          TTermAndConditionCheckbox(),
          SizedBox(height: TSize.spaceBtwSections),
    
          // SignUp Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: ()=>Get.to(()=>VerifyEmailScreen()),
              child: Text("Sign Up"),
            ),
          ),
      
           SizedBox(height: TSize.spaceBtwSections),
       
          // Divider
          TFormDivider(dark: dark, title: "Or Signup With"),
          SizedBox(height: TSize.spaceBtwSections),
        
        //Social icons
          TSocialButton(),
        ],
      ),
    );
  }
}
