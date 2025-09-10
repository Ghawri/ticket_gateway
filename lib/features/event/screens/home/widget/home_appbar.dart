import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/Events/cart/cart_menu_icon.dart';
import 'package:ticket_gateway/common/widgets/appbar/appbar.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';


class THomeAppBar extends StatelessWidget {
  const THomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Let's Find Events nearBy",
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.apply(color: TColors.grey),
          ),
    
          Text(
            "Ambala",
            style: Theme.of(context).textTheme.headlineSmall
                ?.apply(color: TColors.white),
          ),
        ],
      ),
      actions: [TCartCounterIcon(onPressed: (){}, iconColor: TColors.white,)],
    );
  }
  
}
