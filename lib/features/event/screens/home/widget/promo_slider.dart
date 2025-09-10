import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:ticket_gateway/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ticket_gateway/features/event/controllers/home_controller.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';

import '../../../../../common/widgets/images/t_rounded_images.dart';

import '../../../../../utils/constants/sizes.dart';

class TPromoSlider extends StatelessWidget {
  const TPromoSlider({super.key, required this.banners});

  final List<String> banners;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            viewportFraction: 1,
            autoPlay: true, // enable auto sliding
            autoPlayInterval: Duration(seconds: 3), // slide every 3 sec
            autoPlayAnimationDuration: Duration(
              milliseconds: 600,
            ), // smooth animation
            onPageChanged: (index, _) => controller.updatePageIndicator(index),
          ),
          items: banners.map((url) => TRoundedImage(imageUrl: url)).toList(),
        ),
        const SizedBox(height: TSize.spaceBtwItems),

        // slider indicators
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < banners.length; i++)
                  TCircularContainer(
                    width: 20,
                    height: 4,
                    backgrondColor: controller.carouselCurrentIndex.value == i
                        ? TColors.accent
                        : TColors.grey,
                    margin: EdgeInsets.only(right: 6),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
