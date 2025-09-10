import 'package:get/get.dart';

class MustAttendController extends GetxController {
  static MustAttendController get instance => Get.find();

  RxInt currentIndex = 0.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
