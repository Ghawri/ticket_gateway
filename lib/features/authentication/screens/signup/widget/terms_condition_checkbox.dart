import 'package:flutter/material.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';


class TTermAndConditionCheckbox extends StatelessWidget {
  const TTermAndConditionCheckbox({
    super.key,
 
  });


  @override
  Widget build(BuildContext context) {
     final dark = THelperFunctions.isDarkMode(context);
    return Row(
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(value: true, onChanged: (value) {}),
        ),
        
        SizedBox(width: TSize.spaceBtwItems),
        
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "I agree to",
                style: Theme.of(context).textTheme.bodySmall,
              ),
        
              TextSpan(
                text: " Privacy Policy",
                style: Theme.of(context).textTheme.bodyMedium
                    ?.apply(
                      color: dark
                          ? TColors.white
                          : TColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: dark
                          ? TColors.white
                          : TColors.primary,
                    ),
              ),
              TextSpan(
                text: " and ",
                style: Theme.of(context).textTheme.bodySmall,
              ),
        
              TextSpan(
                text: "Terms of use",
                style: Theme.of(context).textTheme.bodyMedium
                    ?.apply(
                      color: dark
                          ? TColors.white
                          : TColors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: dark
                          ? TColors.white
                          : TColors.primary,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
