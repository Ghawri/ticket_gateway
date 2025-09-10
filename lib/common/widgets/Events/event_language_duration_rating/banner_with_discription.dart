import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/Events/event_language_duration_rating/event_lang_time_gener.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';

class TBannerWithDiscription extends StatelessWidget {
  const TBannerWithDiscription({
    super.key,
    required this.image,
    required this.title,
    required this.time,
    required this.gener,
    required this.rating,
    required this.language,
    required this.discription,
  });

  final String image;
  final String title;
  final String time;
  final String gener;
  final String rating;
  final String language;
  final String discription;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
    
      child: Row(
        children: [
          // image container
          Container(
            width: 170,
            height: 400,
            decoration: BoxDecoration(
              color: TColors.white,
              borderRadius: BorderRadius.circular(TSize.cardRadiusMd),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(TSize.cardRadiusMd),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),

          SizedBox(width: TSize.defaultSpace),

          // text description
          SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // heading title
                SizedBox(
                  width: 160,
                  child: Text(
                    title,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineMedium?.apply(color: TColors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                  ),
                ),

                SizedBox(height: TSize.spaceBtwItems / 2),

                // event duration genere rating
                TTimeGenerLanguageAboutEvent(
                  time: time,
                  gener: gener,
                  rating: rating,
                  language: language,
                ),

                SizedBox(height: TSize.spaceBtwItems / 2),

                SizedBox(
                  width: 160,
                  child: Text(
                    discription,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.apply(color: TColors.white),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
