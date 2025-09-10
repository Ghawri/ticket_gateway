import 'package:flutter/material.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
class TFormDivider extends StatelessWidget {
  const TFormDivider({
    super.key,
    required this.dark,
    required this.title,
  });

  final bool dark;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Divider(color: dark ? TColors.grey : TColors.darkGrey, thickness: 0.5,indent: 60  , endIndent: 5)),
        Text(title, style: Theme.of(context).textTheme.labelMedium),
        Flexible(child: Divider(color: dark ? TColors.grey : TColors.darkGrey, thickness: 0.5,indent: 5  , endIndent: 60)),
          
      ],
    );
  }
}
