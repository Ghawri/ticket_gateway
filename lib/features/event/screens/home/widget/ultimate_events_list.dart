import 'package:flutter/material.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/best_events_cards.dart';



class TUltimateEvents extends StatelessWidget {
  const TUltimateEvents({super.key, required this.categories});

  final List<Map<String, dynamic>> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
   height: 230,
      child: GridView.builder(
        scrollDirection: Axis.horizontal, // 👈 horizontal scroll
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 rows
          mainAxisSpacing: 8, // vertical spacing
          crossAxisSpacing: 8, // horizontal spacing
          childAspectRatio: 0.7, // width/height ratio for each item
        ),
        itemCount: 5, // total items
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TBestEventCard(
              imageUrl: category['image'],

              title: category['title'],
              numberOfEvents: category['numberofevent'],
              onpressed: category['onTap'],
              height: 160,
              width: 160,
              textpadding: EdgeInsets.all(20),
            ),
          );
        },
      ),
    );
  }
}
