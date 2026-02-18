import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/models/event.dart';
import 'package:tech_naija_fm/models/event_category.dart';
import 'event_list_item.dart';

class EventsList extends StatelessWidget {
  final String searchText;
  final EventCategory selectedCategory;
  final Function(Event) onEventTap;

  const EventsList({super.key, required this.searchText, required this.selectedCategory, required this.onEventTap});

  @override
  Widget build(BuildContext context) {
    final filteredEvents = dummyEvents.where((event) {
      final matchesSearch = event.title.toLowerCase().contains(searchText);
      bool matchesCategory = true;
      if (selectedCategory == EventCategory.online) {
        matchesCategory = event.location.toLowerCase().contains("virtual");
      } else if (selectedCategory == EventCategory.free) {
        matchesCategory = !event.isPaid;
      } else if (selectedCategory == EventCategory.paid) {
        matchesCategory = event.isPaid;
      }
      return matchesSearch && matchesCategory;
    }).toList();

    if (filteredEvents.isEmpty) {
      return Center(
        child: Text(AppStrings.ui.noEventsFound, style: const TextStyle(color: Colors.grey)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredEvents.length,
      itemBuilder: (context, index) {
        final event = filteredEvents[index];
        return GestureDetector(
          onTap: () => onEventTap(event),
          child: EventListItem(event: event),
        );
      },
    );
  }
}
