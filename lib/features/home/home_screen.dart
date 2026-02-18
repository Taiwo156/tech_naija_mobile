import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/features/home/providers/home_provider.dart';
import 'package:tech_naija_fm/features/home/widgets/episode_card.dart';
import 'package:tech_naija_fm/features/home/widgets/featured_card.dart';
import 'package:tech_naija_fm/features/home/widgets/home_header.dart';
import 'package:tech_naija_fm/features/podcasts/episode_details_screen.dart';
import 'package:tech_naija_fm/models/episode.dart';
import 'package:tech_naija_fm/providers/dashboard_provider.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';
import 'package:tech_naija_fm/core/services/url_launcher_service.dart';

import 'widgets/home_section_header.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  void _onRetry() {
    ref.read(homeProvider.notifier).refresh();
  }

  void _onPlayFeaturedEpisode(Episode episode) {
    if (episode.videoUrl.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppStrings.ui.videoNotFound)));
      }
      return;
    }
    UrlLauncherService().launchYoutube(episode.videoUrl);
  }

  void _navigateToEpisodeDetails(Episode episode) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => EpisodeDetailsScreen(episode: episode)));
  }

  void _onSeeAllEpisodes() {
    ref.read(dashboardProvider.notifier).goToPodcasts();
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeProvider);
    final latestEpisodes = homeState.latestEpisodes;

    if (homeState.isLoading) {
      return const Scaffold(
        backgroundColor: AppColours.primary,
        body: Center(child: CircularProgressIndicator(color: AppColours.white)),
      );
    }

    if (homeState.errorMessage != null) {
      return Scaffold(
        backgroundColor: AppColours.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: AppColours.error, size: 60),
                const SizedBox(height: 16),
                Text(
                  homeState.errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColours.white70, fontSize: 16),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: _onRetry,
                  icon: const Icon(Icons.refresh, color: AppColours.white),
                  label: Text(AppStrings.actions.tryAgain, style: const TextStyle(color: AppColours.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColours.navBarSelected,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: AppColours.primary,
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () async => _onRetry(),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const HomeHeader(),
                  const SizedBox(height: 16),
                  if (latestEpisodes.isNotEmpty) FeaturedCard(episode: latestEpisodes[0], onPlayTap: () => _onPlayFeaturedEpisode(latestEpisodes[0])),
                  const SizedBox(height: 24),
                  HomeSectionHeader(title: AppStrings.ui.latestEpisodes, indicatorColor: AppColours.walkthroughGreen, onSeeAll: _onSeeAllEpisodes),
                  if (latestEpisodes.isNotEmpty)
                    SizedBox(
                      height: 240,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: latestEpisodes.length,
                        itemBuilder: (context, index) {
                          final episode = latestEpisodes[index];
                          return GestureDetector(
                            onTap: () => _navigateToEpisodeDetails(episode),
                            child: EpisodeCard(title: episode.title, guest: episode.guestName, imageUrl: episode.imageUrl),
                          );
                        },
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(AppStrings.ui.episodesNotFound, style: const TextStyle(color: AppColours.white70)),
                    ),
                  const SizedBox(height: 24),
                  // HomeSectionHeader(title: AppStrings.ui.upcomingEvents, indicatorColor: AppColours.walkthroughBlue, onSeeAll: _onSeeAllEvents),
                  // if (latestEvents.isNotEmpty)
                  //   Padding(
                  //     padding: const EdgeInsets.symmetric(horizontal: 16),
                  //     child: Column(
                  //       children: latestEvents.take(3).map((event) {
                  //         return GestureDetector(
                  //           onTap: () => _navigateToEventDetails(event),
                  //           child: EventCard(event: event),
                  //         );
                  //       }).toList(),
                  //     ),
                  //   )
                  // else
                  //   const Padding(
                  //     padding: EdgeInsets.symmetric(horizontal: 16),
                  //     child: Text("No upcoming events", style: TextStyle(color: Colors.white70)),
                  //   ),
                  // const SizedBox(height: 140),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class MiniPlayer extends StatelessWidget {
//   final double progress;
//   final int currentSeconds;
//   final bool isPlaying;
//   final VoidCallback onToggle;
//   final VoidCallback onClose;

//   const MiniPlayer({super.key, required this.progress, required this.currentSeconds, required this.isPlaying, required this.onToggle, required this.onClose});

//   String _formatTime(int seconds) {
//     int mins = seconds ~/ 60;
//     int secs = seconds % 60;
//     return "$mins:${secs.toString().padLeft(2, '0')}";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final episode = latestEpisodes[0];
//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
//       decoration: const BoxDecoration(
//         color: AppColours.navBarBackground,
//         border: Border(top: BorderSide(color: Colors.white10)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8),
//                 child: Image.network(episode.imageUrl, height: 48, width: 48, fit: BoxFit.cover),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       episode.title,
//                       style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(episode.guest, style: const TextStyle(color: AppColours.mutedForeground, fontSize: 12)),
//                   ],
//                 ),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.close, color: Colors.white70),
//                 onPressed: onClose,
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           LinearProgressIndicator(
//             value: progress,
//             backgroundColor: Colors.white10,
//             valueColor: const AlwaysStoppedAnimation<Color>(AppColours.notificationMic),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 4),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(_formatTime(currentSeconds), style: const TextStyle(color: Colors.white54, fontSize: 10)),
//                 const Text("54:00", style: TextStyle(color: Colors.white54, fontSize: 10)),
//               ],
//             ),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               const Text(
//                 "1x",
//                 style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold),
//               ),
//               const Icon(Icons.skip_previous, color: Colors.white, size: 32),
//               GestureDetector(
//                 onTap: onToggle,
//                 child: Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: const BoxDecoration(color: AppColours.notificationMic, shape: BoxShape.circle),
//                   child: Icon(isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 36),
//                 ),
//               ),
//               const Icon(Icons.skip_next, color: Colors.white, size: 32),
//               const Icon(Icons.volume_up, color: Colors.white70),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
