import 'package:flutter/material.dart';
import 'package:ticket_gateway/features/authentication/controllers/onboarding_controller.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/device/device_utility.dart';


class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: TDeviceUtils.getAppBarHeight(),
      right: TSize.defaultSpace,
      child: TextButton(onPressed: ()=>OnboardingController.instance.skipPage(), child: const Text('skip')),
    );
  }
}