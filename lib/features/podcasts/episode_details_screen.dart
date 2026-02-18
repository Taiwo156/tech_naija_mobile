import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/models/episode.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';
import 'package:tech_naija_fm/core/services/url_launcher_service.dart';

class EpisodeDetailsScreen extends StatelessWidget {
  final Episode episode;
  const EpisodeDetailsScreen({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    final bool showChaptersAndVideo = episode.title.contains("Building FinTech");

    return Scaffold(
      backgroundColor: AppColours.primary,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(AppStrings.ui.episodeDetails)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CachedNetworkImage(
                    imageUrl: episode.imageUrl,
                    height: 350,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(color: AppColours.navBarBackground),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.access_time, color: AppColours.mutedForeground, size: 16),
                            const SizedBox(width: 8),
                            Text(
                              "${episode.duration}  •  ${episode.fullFormattedDate}",
                              style: const TextStyle(color: AppColours.mutedForeground, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Wrap(spacing: 8, runSpacing: 8, children: episode.tags.map((tag) => EpisodeTagChip(label: tag)).toList()),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  if (episode.videoUrl.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppStrings.ui.videoNotFound)));
                                    return;
                                  }
                                  UrlLauncherService().launchYoutube(episode.videoUrl);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColours.navBarSelected,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(borderRadius: .circular(12)),
                                ),
                                icon: const Icon(Icons.play_arrow, color: AppColours.white),
                                label: Text(
                                  AppStrings.ui.playEpisode,
                                  style: const TextStyle(color: AppColours.white, fontWeight: .bold),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const EpisodeActionBtn(icon: Icons.file_download_outlined),
                            const SizedBox(width: 12),
                            const EpisodeActionBtn(icon: Icons.bookmark_border),
                            const SizedBox(width: 12),
                            const EpisodeActionBtn(icon: Icons.share_outlined),
                          ],
                        ),
                        const SizedBox(height: 32),
                        Text(
                          AppStrings.ui.guest,
                          style: const TextStyle(color: AppColours.mutedForeground, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        EpisodeGuestCard(name: episode.guestName),
                        const SizedBox(height: 32),
                        Text(
                          AppStrings.ui.aboutEpisode,
                          style: const TextStyle(color: AppColours.mutedForeground, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "${AppStrings.ui.episodeDescriptionPrefix} ${episode.guestName} ${AppStrings.ui.episodeDescriptionSuffix}",
                          style: const TextStyle(color: AppColours.white70, height: 1.5),
                        ),
                        if (showChaptersAndVideo) ...[
                          const SizedBox(height: 32),
                          Text(
                            AppStrings.ui.chapters,
                            style: const TextStyle(color: AppColours.mutedForeground, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 16),
                          EpisodeChapterItem(time: "0:00", title: AppStrings.ui.intro, isSelected: true),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EpisodeGuestCard extends StatelessWidget {
  final String name;
  const EpisodeGuestCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColours.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          const CircleAvatar(radius: 25, child: Icon(Icons.person)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: AppColours.black, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(AppStrings.ui.founderTitle, style: const TextStyle(color: AppColours.black54, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColours.black26),
        ],
      ),
    );
  }
}

class EpisodeTagChip extends StatelessWidget {
  final String label;
  const EpisodeTagChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: AppColours.notificationMic.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
      child: Text(
        label,
        style: const TextStyle(color: AppColours.notificationMic, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class EpisodeActionBtn extends StatelessWidget {
  final IconData icon;
  const EpisodeActionBtn({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColours.white, borderRadius: BorderRadius.circular(12)),
      child: Icon(icon, color: AppColours.black, size: 22),
    );
  }
}

class EpisodeChapterItem extends StatelessWidget {
  final String time;
  final String title;
  final bool isSelected;

  const EpisodeChapterItem({super.key, required this.time, required this.title, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: isSelected ? AppColours.white : AppColours.transparent, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Text(
            time,
            style: TextStyle(color: isSelected ? AppColours.black : AppColours.white70, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 16),
          Text(title, style: TextStyle(color: isSelected ? AppColours.black : AppColours.white70)),
        ],
      ),
    );
  }
}

class YoutubePlaceholder extends StatelessWidget {
  const YoutubePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(16)),
      child: const Center(child: Icon(Icons.play_circle_filled, color: AppColours.white, size: 64)),
    );
  }
}
