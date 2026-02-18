import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/themes/app_colours.dart';
import 'package:tech_naija_fm/models/guest.dart';

import 'package:tech_naija_fm/features/guests/guest_details_screen.dart';
import '../../../core/services/url_launcher_service.dart';

class GuestCard extends StatelessWidget {
  final Guest guest;

  const GuestCard({super.key, required this.guest});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColours.navBarBackground.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColours.white.withValues(alpha: 0.1)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => GuestDetailsScreen(guest: guest)));
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  CachedNetworkImage(
                    imageUrl: guest.imageUrl,
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(color: AppColours.navBarBackground),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black.withValues(alpha: 0.8), Colors.transparent],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    right: 8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (guest.socialLinks.containsKey('twitter')) ...[
                          _SocialIcon(url: guest.socialLinks['twitter']!, icon: Icons.alternate_email),
                          const SizedBox(width: 8),
                        ],
                        if (guest.socialLinks.containsKey('linkedin')) ...[
                          _SocialIcon(url: guest.socialLinks['linkedin']!, icon: Icons.business),
                          const SizedBox(width: 8),
                        ],
                        if (guest.socialLinks.containsKey('website')) ...[
                          _SocialIcon(url: guest.socialLinks['website']!, icon: Icons.language),
                          const SizedBox(width: 8),
                        ],
                        if (guest.socialLinks.containsKey('github')) _SocialIcon(url: guest.socialLinks['github']!, icon: Icons.code),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      guest.name,
                      style: const TextStyle(color: AppColours.white, fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guest.role,
                      style: const TextStyle(color: AppColours.mutedForeground, fontSize: 12),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    if (guest.company != null && guest.company!.isNotEmpty)
                      Row(
                        children: [
                          const Icon(Icons.business, size: 12, color: AppColours.mutedForeground),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              guest.company!,
                              style: const TextStyle(color: AppColours.mutedForeground, fontSize: 10),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    if (guest.location != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 12, color: AppColours.mutedForeground),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              guest.location!,
                              style: const TextStyle(color: AppColours.mutedForeground, fontSize: 10),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final String url;
  final IconData icon;

  const _SocialIcon({required this.url, required this.icon});

  void _launchUrl() {
    UrlLauncherService().launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _launchUrl,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: AppColours.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(6)),
        child: Icon(icon, color: AppColours.white, size: 14),
      ),
    );
  }
}
