import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:ticket_gateway/features/authentication/controllers/onboarding_controller.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/device/device_utility.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';

class OnBoradingDotNavigation extends StatelessWidget {
  const OnBoradingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;

    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: TDeviceUtils.getBottomNavigationBarHeight()+25,
      left: TSize.defaultSpace,
      
      child: SmoothPageIndicator(
        effect: ExpandingDotsEffect(activeDotColor: dark ? TColors.light: TColors.dark,dotHeight: 6),
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3));
  }
}

