import 'package:flutter/material.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';
import 'package:ticket_gateway/utils/constants/sizes.dart';

class TBestEventCard extends StatelessWidget {
  const TBestEventCard({
    super.key,
    this.width = 110,
    this.height = 120,
    required this.imageUrl,
    this.applyImageradius = true,
    this.border,

    this.fit = BoxFit.contain,
    this.padding,
    this.isNetworkImage = false,
    this.onpressed,
    this.borderRadius = TSize.md,
    required this.title,
    required this.numberOfEvents,
    this.textpadding, 
     this.shadow ,
  });

  final double? width, height;
  final String imageUrl;
  final bool applyImageradius;
  final BoxBorder? border;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isNetworkImage;
  final VoidCallback? onpressed;
  final double borderRadius;
  final EdgeInsetsGeometry? textpadding;

  final String title, numberOfEvents;
  final List<BoxShadow>? shadow;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        width: width,
        height: width,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          borderRadius: BorderRadius.circular(16),
          boxShadow: shadow,
        ),

        child: Stack(
          children: [
            //image shows on this
            ClipRRect(
              borderRadius: applyImageradius
                  ? BorderRadius.circular(borderRadius)
                  : BorderRadius.zero,
              child: Image(
                image: isNetworkImage
                    ? NetworkImage(imageUrl)
                    : AssetImage(imageUrl) as ImageProvider,
                fit: fit,
              ),
            ),

            //text data on the card
            Padding(
              padding: textpadding ?? const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: TColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    numberOfEvents,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: TColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
