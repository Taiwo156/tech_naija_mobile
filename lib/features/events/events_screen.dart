import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/models/event_category.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';
import 'widgets/events_search_bar.dart';
import 'widgets/events_filter_chips.dart';
import 'widgets/events_list.dart';
import 'event_details_screen.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  EventCategory selectedCategory = EventCategory.all;
  final TextEditingController _searchController = TextEditingController();
  String _searchText = "";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _searchText = _searchController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColours.primary,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),
          _buildHeader(),
          const SizedBox(height: 25),
          EventsSearchBar(controller: _searchController),
          const SizedBox(height: 25),
          EventsFilterChips(selectedCategory: selectedCategory, onCategorySelected: (cat) => setState(() => selectedCategory = cat)),
          const SizedBox(height: 10),
          const Divider(color: Colors.white10, height: 1),
          Expanded(
            child: EventsList(
              searchText: _searchText,
              selectedCategory: selectedCategory,
              onEventTap: (event) {
                Navigator.push(context, MaterialPageRoute(builder: (context) => EventDetailsScreen(event: event)));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        AppStrings.ui.eventsHeader,
        style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold),
      ),
    );
  }
}
