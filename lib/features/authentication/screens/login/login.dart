import 'package:flutter/material.dart';


import 'package:ticket_gateway/common/styles/spacing_style.dart';
import 'package:ticket_gateway/common/widgets/login_signup/form_divider.dart';
import 'package:ticket_gateway/common/widgets/login_signup/social_button.dart';
import 'package:ticket_gateway/features/authentication/screens/login/widget/login_form.dart';

import 'package:ticket_gateway/utils/constants/image_strings.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Logo , heading and subTitle
              Image(height: 150, image: AssetImage(TImages.lightAppLogo)),
              Text(
                "Registration form",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: TSize.sm),
              Text(
                "this is sub text that is shown at the bottom of the title ",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
      
              /// This is login form
              TLoginForm(),
      
              /// Divider
              
              TFormDivider(dark: dark, title:"Or Sign in With"),

                const SizedBox(height: TSize.spaceBtwSections,),

              ///Footer
              TSocialButton(),              
            
            ],
          ),
        ),
      ),
    );
  }
}
