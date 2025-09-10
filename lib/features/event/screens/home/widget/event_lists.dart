import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/Events/events_list_with_rating/events_list.dart';


class TEventsList extends StatelessWidget {
  const TEventsList({super.key, required this.categories});

  final List<Map<String, dynamic>> categories;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: SizedBox(
        height: 250,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: 9,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, index) {
            final category = categories[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TEventsWithText(
                image: category["image"],
                title: category["title"],
                onTap: category["onTap"],
              ),
            );
          },
        ),
      ),
    );
  }
}
