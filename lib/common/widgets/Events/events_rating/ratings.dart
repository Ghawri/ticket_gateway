import 'package:flutter/material.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';


class TEventRatings extends StatelessWidget {
  const TEventRatings({
    super.key,
    required this.rating,
    required this.likes,
    required this.icon,
  });

  final String rating, likes;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Container(
      width: 130,

      padding: EdgeInsets.symmetric(horizontal: 5), // inner padding
      decoration: BoxDecoration(
        color: dark? TColors.black : Colors.grey.shade300, // background color
        borderRadius: BorderRadius.circular(7), // rounded corners
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: TColors.accent),
              SizedBox(width: TSize.spaceBtwItems / 3),
              Text(rating, style: Theme.of(context).textTheme.labelLarge),
            ],
          ),

         
          Text(
            likes,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.apply(color: dark? TColors.grey:TColors.darkerGrey),
          ),
        ],
      ),
    );
  }
}
