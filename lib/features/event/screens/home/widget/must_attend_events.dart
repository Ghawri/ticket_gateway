import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/Events/event_language_duration_rating/banner_with_discription.dart';

import 'package:ticket_gateway/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ticket_gateway/features/event/controllers/must__attend_controller.dart';
import 'package:ticket_gateway/features/event/models/must_attend_event_model.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';

class TLiveAttendEventBannerAndDiscription extends StatelessWidget {
  final List<BannerModel> banners;
  const TLiveAttendEventBannerAndDiscription({
    super.key,

    required this.banners,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MustAttendController());
    return SizedBox(
      height: 340,
      child: Column(
     
         
        children: [
          //image and text deiscription
          SizedBox(height: TSize.spaceBtwSections),
      
          Expanded(
            child: CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 600),
                onPageChanged: (index,_) => controller.changeIndex(index)
               
                
              ),
              items: banners.map((banner) {
                return TBannerWithDiscription(
                  image: banner.image,
                  title: banner.title,
                  time: banner.time,
                  gener: banner.genere,
                  rating: banner.rating,
                  language: banner.language,
                  discription: banner.description,
                );
              }).toList(),
            ),
          ),
      
          SizedBox(height: TSize.spaceBtwSections),
      
          // indicator of slider
          Padding(
              padding: EdgeInsets.only(bottom: TSize.spaceBtwSections),
            child: Center(
              child: Obx(
                ()=> Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < banners.length; i++)
                      TCircularContainer(
                        width: 20,
                        height: 4,
                        backgrondColor:  controller.currentIndex == i? TColors.accent: TColors.grey,
                        margin: EdgeInsets.only(right: 6),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
