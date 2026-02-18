import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';
import 'package:tech_naija_fm/models/event.dart';

class EventCard extends StatelessWidget {
  final Event event;
  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 160,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: AppColours.navBarBackground, borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Positioned.fill(
            child: CachedNetworkImage(
              imageUrl: event.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(color: AppColours.navBarBackground),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
          Positioned.fill(child: Container(color: Colors.black.withValues(alpha: 0.65))),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                const _EventDateIndicator(),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        event.title,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(event.time, style: const TextStyle(color: Colors.white, fontSize: 13)),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Icon(Icons.circle, size: 4, color: Colors.white),
                          ),
                          _PaidStatusBadge(isPaid: event.isPaid, price: event.price),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EventDateIndicator extends StatelessWidget {
  const _EventDateIndicator();

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class _PaidStatusBadge extends StatelessWidget {
  final bool isPaid;
  final String price;

  const _PaidStatusBadge({required this.isPaid, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: AppColours.walkthroughGreen.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
      child: Text(
        isPaid ? price : AppStrings.ui.freeLabel,
        style: const TextStyle(color: AppColours.walkthroughGreen, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}
