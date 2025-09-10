import 'package:flutter/material.dart';
import 'package:ticket_gateway/features/authentication/controllers/onboarding_controller.dart';
import 'package:ticket_gateway/features/authentication/screens/onboarding/wedgets/onboarding_dot_navigation.dart';
import 'package:ticket_gateway/features/authentication/screens/onboarding/wedgets/onboarding_next_button.dart';
import 'package:ticket_gateway/features/authentication/screens/onboarding/wedgets/onboarding_page.dart';
import 'package:ticket_gateway/utils/constants/image_strings.dart';
import 'package:ticket_gateway/utils/constants/text_strings.dart';
import 'wedgets/onboarding_skip.dart';

import 'package:get/get.dart';


class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    return Scaffold(
      body: Stack(
        children: [
          /// Horizinatal scrollable pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingPage(
                image: TImages.onboardingimg1,
                title: TTexts.onBoardTitle1,
                subtitle: TTexts.onBoardSub1,
              ),
              OnBoardingPage(
                image: TImages.onboardingimg2,
                title: TTexts.onBoardTitle2,
                subtitle: TTexts.onBoardSub2,
              ),
              OnBoardingPage(
                image: TImages.onboardingimg3,
                title: TTexts.onBoardTitle3,
                subtitle: TTexts.onBoardSub3,
              ),
            ],
          ),

          ///skip buttons
          OnBoardingSkip(),

          /// Dot Navigation SmoothPageIndicator
          OnBoradingDotNavigation(),

          /// Circular Button
          OnBoardingNextButton(),
        ],
      ),
    );
  }
}
