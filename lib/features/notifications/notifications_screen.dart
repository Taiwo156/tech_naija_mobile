import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColours.primary,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppStrings.ui.notifications,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              AppStrings.ui.markAllRead,
              style: const TextStyle(color: AppColours.notificationMic, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          NotificationItem(
            icon: Icons.mic_none,
            iconColor: AppColours.notificationMic,
            title: AppStrings.ui.newEpisodeTitle,
            subtitle: AppStrings.ui.fintechSubtitle,
            time: AppStrings.ui.seventeenDaysAgo,
            isNew: true,
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => EpisodeDetailsScreen(episode: latestEpisodes[0])));
            },
          ),
          NotificationItem(
            icon: Icons.calendar_today_outlined,
            iconColor: AppColours.notificationCalendar,
            title: AppStrings.ui.eventReminderTitle,
            subtitle: AppStrings.ui.founderFiresideSubtitle,
            time: AppStrings.ui.fourteenDaysAgo,
            isNew: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;
  final bool isNew;
  final VoidCallback onTap;

  const NotificationItem({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isNew,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isNew ? Colors.white.withValues(alpha: 0.05) : Colors.transparent,
          border: const Border(bottom: BorderSide(color: Colors.white10)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      if (isNew)
                        Container(
                          height: 8,
                          width: 8,
                          decoration: const BoxDecoration(color: AppColours.notificationMic, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(time, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
