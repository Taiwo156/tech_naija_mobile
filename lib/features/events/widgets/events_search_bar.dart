import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/core/themes/app_colours.dart';

class EventsSearchBar extends StatelessWidget {
  final TextEditingController controller;
  const EventsSearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: controller,
        cursorColor: AppColours.navBarSelected,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: AppStrings.ui.eventSearchHint,
          hintStyle: TextStyle(color: AppColours.mutedForeground.withValues(alpha: 0.6)),
          prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 22),
          filled: true,
          fillColor: AppColours.navBarBackground.withValues(alpha: 0.4),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColours.navBarSelected, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
