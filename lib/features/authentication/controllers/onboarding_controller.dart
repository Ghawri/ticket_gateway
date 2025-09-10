

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ticket_gateway/features/authentication/screens/login/login.dart';


class OnboardingController extends GetxController {

  static OnboardingController get instance => Get.find();

  // variables
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  //update currentt Index when Page scroll
  void updatePageIndicator(index)=>currentPageIndex.value =index;


  //jump to the spcific dot selected page.
  void dotNavigationClick(index){
    currentPageIndex.value=index;

    pageController.jumpToPage(index);

  }


  //update current Index & jump to next page
  void nextPage(){
    if(currentPageIndex.value==2){
     Get.offAll(const LoginScreen());
    }{
      currentPageIndex.value +=1;
      pageController.jumpToPage(currentPageIndex.value);
    }

  }

  //update current index & jump to last page
  void skipPage(){
    currentPageIndex.value= 2;
 Get.offAll(const LoginScreen());

  }
}