import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:ticket_gateway/common/widgets/Events/events_rating/ratings.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';

class TEventsWithText extends StatelessWidget {
  const TEventsWithText({
    super.key,
    required this.image,
    required this.title,
    this.textColor,
    this.backgroundColor,
    required this.onTap,
  });

  final String image, title;
  final Color? textColor;
  final Color? backgroundColor;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Events banners
            Container(
              width: 130,
              height: 185,

              decoration: BoxDecoration(
                color:
                    backgroundColor ?? (dark ? TColors.black : TColors.white),
                borderRadius: BorderRadius.circular(TSize.cardRadiusMd),
              ),
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(TSize.cardRadiusMd),
                  child: Image(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),
            ),
     SizedBox(height: TSize.spaceBtwItems / 3),
            //rating
            TEventRatings(rating: '132k', likes: 'Likes', icon: Iconsax.star),

            //events title
            SizedBox(height: TSize.spaceBtwItems / 2),
            SizedBox(
              width: 120,
              child: Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.apply(color:dark? TColors.white: TColors.black),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true
              ),
            ),
          ],
        ),
      ),
    );
  }
}
