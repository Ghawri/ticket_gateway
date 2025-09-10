import 'package:flutter/material.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';


class TTimeGenerLanguageAboutEvent extends StatelessWidget {
  const TTimeGenerLanguageAboutEvent({
    super.key,
    required this.time,
    required this.gener,
    required this.rating,
    required this.language,
  });

  final String time, gener, rating, language;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: RichText(
        text: TextSpan(
          text: time, // time duration
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.apply(color: TColors.white),
          children: <TextSpan>[
            TextSpan(
              text: gener,
              style: Theme.of(context).textTheme.bodyMedium?.apply(color: TColors.white)
            ),
            TextSpan(
              text: rating,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(
              text: language,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey[300],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
