import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:ticket_gateway/features/event/screens/home/home.dart';
import 'dart:ui'; // for ImageFilter

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});



@override
Widget build(BuildContext context) {
  final controller = Get.put(NavigationController());

  return Scaffold(
    body: Obx(() => controller.screens[controller.selectedIndex.value]),

    bottomNavigationBar: Obx(
      () => ClipRRect(
       
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20), // stronger blur
          child: Container(
            color: Colors.black.withOpacity(0.1), // remove white, pure glass blur
            child: NavigationBar(
              height: 65,
              backgroundColor: Colors.transparent, // FULLY transparent
              elevation: 0, // no shadow
              indicatorColor: Colors.blue.withOpacity(0.25), // soft indicator
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

              selectedIndex: controller.selectedIndex.value,
              onDestinationSelected: (index) {
                controller.selectedIndex.value = index;
              },

              destinations: const [
                NavigationDestination(
                  icon: Icon(Iconsax.home),
                  label: "Home",
                ),
                NavigationDestination(
                  icon: Icon(Iconsax.ticket),
                  label: "Live Events",
                ),
                NavigationDestination(
                  icon: Icon(Iconsax.user),
                  label: "Profile",
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
}


class NavigationController extends GetxController{

  final Rx<int> selectedIndex =0.obs;

  final screens =[HomeScreen(),Container( color: Colors.blue),
  Container( color: Colors.blueGrey),];
}