import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../themes/app_colours.dart';

class EpisodeCard extends StatelessWidget {
  final String title;
  final String guest;
  final String imageUrl;

  const EpisodeCard({super.key, required this.title, required this.guest, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 1,
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: Colors.white10),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, height: 1.3),
          ),
          const SizedBox(height: 6),
          Text(guest, style: const TextStyle(color: AppColours.mutedForeground, fontSize: 12)),
        ],
      ),
    );
  }
}
