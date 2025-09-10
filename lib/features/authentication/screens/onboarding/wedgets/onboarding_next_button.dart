import 'package:flutter/material.dart';
import 'package:ticket_gateway/features/authentication/controllers/onboarding_controller.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/device/device_utility.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';
class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
      right: TSize.defaultSpace,
      bottom: TDeviceUtils.getBottomNavigationBarHeight(),
      child: ElevatedButton(
        onPressed: ()=>OnboardingController.instance.nextPage(),
        style: ElevatedButton.styleFrom(shape:  CircleBorder(), backgroundColor: dark? TColors.primary : Colors.black ),
        child: Icon(Icons.keyboard_arrow_right_rounded),
      ),
    );
  }
}
