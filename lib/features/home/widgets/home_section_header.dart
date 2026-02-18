import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';

class HomeSectionHeader extends StatelessWidget {
  final String title;
  final Color indicatorColor;
  final VoidCallback onSeeAll;

  const HomeSectionHeader({super.key, required this.title, required this.indicatorColor, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(color: indicatorColor, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColours.white),
            ),
          ),
          GestureDetector(
            onTap: onSeeAll,
            child: Row(
              children: [
                Text(AppStrings.ui.seeAll, style: TextStyle(color: indicatorColor, fontSize: 14)),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right, color: indicatorColor, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
