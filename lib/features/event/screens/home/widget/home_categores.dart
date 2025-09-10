import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/image_text_widget/vertical_image_text.dart';

class THomeCategores extends StatelessWidget {
  const THomeCategores({super.key, required this.categories});

  final List<Map<String, dynamic>> categories;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final category = categories[index];
          return TVerticleImageText(
            
            image: category["image"],
            title: category["title"],
            onTap: category["onTap"],
          );
        },
      ),
    );
  }
}
