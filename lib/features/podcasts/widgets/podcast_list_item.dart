import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../themes/app_colours.dart';
import '../../../models/episode.dart';

class PodcastListItem extends StatelessWidget {
  final Episode episode;
  const PodcastListItem({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColours.navBarBackground.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: episode.imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: AppColours.navBarBackground),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  episode.title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(episode.guestName, style: TextStyle(color: AppColours.mutedForeground, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  spacing: 12,
                  children: [
                    if (episode.duration.isNotEmpty) _DurationBadge(episode.duration),
                    Text(episode.fullFormattedDate, style: TextStyle(color: AppColours.mutedForeground, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DurationBadge extends StatelessWidget {
  final String duration;
  const _DurationBadge(this.duration);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          const Icon(Icons.access_time, size: 14, color: AppColours.mutedForeground),
          const SizedBox(width: 4),
          Text(duration, style: TextStyle(color: AppColours.mutedForeground, fontSize: 12)),
        ],
      ),
    );
  }
}
