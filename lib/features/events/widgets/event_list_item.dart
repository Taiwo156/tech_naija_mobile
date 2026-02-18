import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/core/themes/app_colours.dart';
import 'package:tech_naija_fm/models/event.dart';

class EventListItem extends StatelessWidget {
  final Event event;
  const EventListItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(color: AppColours.navBarBackground.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: CachedNetworkImage(
                  imageUrl: event.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: AppColours.navBarBackground),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              Positioned(
                left: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        DateFormat('MMM').format(event.date).toUpperCase(),
                        style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        event.date.day.toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: Row(
                  children: [
                    EventBadge(
                      text: event.isVirtual ? AppStrings.ui.online : AppStrings.ui.inPerson,
                      color: AppColours.walkthroughBlue,
                      icon: event.isVirtual ? Icons.public : Icons.location_on,
                    ),
                    const SizedBox(width: 8),
                    EventBadge(
                      text: event.isPaid ? AppStrings.ui.paid : AppStrings.ui.freeLabel,
                      color: event.isPaid ? const Color(0xFFFACC15) : AppColours.navBarSelected,
                      icon: event.isPaid ? Icons.confirmation_number : Icons.confirmation_num_outlined,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(color: AppColours.navBarSelected, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                EventInfoRow(icon: Icons.calendar_today, text: event.time),
                const SizedBox(height: 8),
                EventInfoRow(icon: Icons.location_on_outlined, text: event.location),
                const SizedBox(height: 16),
                Text(
                  event.description,
                  style: const TextStyle(color: AppColours.mutedForeground, fontSize: 14),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppStrings.ui.priceLabel, style: const TextStyle(color: Colors.white70, fontSize: 16)),
                    Text(
                      event.price,
                      style: const TextStyle(color: AppColours.navBarSelected, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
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

class EventBadge extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;

  const EventBadge({super.key, required this.text, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class EventInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const EventInfoRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColours.navBarSelected),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14)),
      ],
    );
  }
}
