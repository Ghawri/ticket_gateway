import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';
import 'package:ticket_gateway/utils/device/device_utility.dart';
import 'package:ticket_gateway/utils/helpers/helper_functions.dart';


class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    this.icon= Iconsax.search_normal_copy,
   this.showBackground= true,
   this.showBoarder = true,
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBoarder;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: TSize.defaultSpace),
      child: Container(
        width: TDeviceUtils.getScreenWidth(context),
        padding: EdgeInsets.all(TSize.md),
        decoration: BoxDecoration(
          color: showBackground
              ? dark
                    ? TColors.dark
                    : TColors.light
              : Colors.transparent,
          borderRadius: BorderRadius.circular(TSize.cardRadiusLg),
          border: showBoarder ? Border.all(color: TColors.grey) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: TColors.darkerGrey),
            SizedBox(width: TSize.spaceBtwItems),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
