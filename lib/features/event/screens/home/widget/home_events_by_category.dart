import 'package:flutter/material.dart';
import 'package:ticket_gateway/features/event/screens/home/widget/best_events_cards.dart';


class TEventsByCategory extends StatelessWidget {
  const TEventsByCategory({super.key, required this.categories});

  final List<Map<String, dynamic>> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final category = categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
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
