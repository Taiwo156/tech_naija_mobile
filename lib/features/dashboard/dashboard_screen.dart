import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/features/guests/guests_screen.dart';
import 'package:tech_naija_fm/features/home/home_screen.dart';
import 'package:tech_naija_fm/features/podcasts/podcasts_screen.dart';
import 'package:tech_naija_fm/providers/dashboard_provider.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(dashboardProvider);

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: const [
            HomeScreen(),
            PodcastsScreen(),
            //  VideosScreen(),
            GuestsScreen(),
            // EventsScreen(),
            //  ProfileScreen()
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) => ref.read(dashboardProvider.notifier).setIndex(index),
          items: [
            _DashboardNavItem(inactiveIcon: Icons.home_outlined, activeIcon: Icons.home, label: AppStrings.actions.homeTab, isSelected: selectedIndex == 0),
            _DashboardNavItem(inactiveIcon: Icons.mic_none, activeIcon: Icons.mic, label: AppStrings.actions.podcastsTab, isSelected: selectedIndex == 1),
            // DashboardNavItem(
            //   inactiveIcon: Icons.video_library_outlined,
            //   activeIcon: Icons.video_library,
            //   label: AppStrings.actions.videosTab,
            //   isSelected: selectedIndex == 2,
            // ),
            _DashboardNavItem(
              inactiveIcon: Icons.people_outline,
              activeIcon: Icons.people,
              label: AppStrings.actions.guestsTab,
              isSelected: selectedIndex == 2,
            ),
            // DashboardNavItem(
            //   inactiveIcon: Icons.calendar_month_outlined,
            //   activeIcon: Icons.calendar_month,
            //   label: AppStrings.actions.eventsTab,
            //   isSelected: selectedIndex == 3,
            // ),
          ],
        ),
      ),
    );
  }
}

class _DashboardNavItem extends BottomNavigationBarItem {
  _DashboardNavItem({required IconData inactiveIcon, required IconData activeIcon, required String label, required bool isSelected})
    : super(
        icon: isSelected
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 24,
                    height: 3,
                    decoration: BoxDecoration(color: AppColours.navBarSelected, borderRadius: BorderRadius.circular(2)),
                  ),
                  const SizedBox(height: 4),
                  Icon(activeIcon),
                ],
              )
            : Icon(inactiveIcon),
        label: label,
      );
}
