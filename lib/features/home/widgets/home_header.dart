import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.ui.appName,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColours.white),
              ),
              Text(AppStrings.ui.tagline, style: const TextStyle(color: AppColours.mutedForeground, fontSize: 14)),
            ],
          ),
          // GestureDetector(
          //   onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationsScreen())),
          //   child: Container(
          //     padding: const EdgeInsets.all(10),
          //     decoration: BoxDecoration(color: AppColours.navBarBackground, borderRadius: BorderRadius.circular(12)),
          //     child: Stack(
          //       children: [
          //         const Icon(Icons.notifications_none, color: Colors.white, size: 26),
          //         Positioned(
          //           right: 2,
          //           top: 2,
          //           child: Container(
          //             height: 10,
          //             width: 10,
          //             decoration: BoxDecoration(
          //               color: AppColours.notificationMic,
          //               shape: BoxShape.circle,
          //               border: Border.all(color: AppColours.navBarBackground, width: 1.5),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
