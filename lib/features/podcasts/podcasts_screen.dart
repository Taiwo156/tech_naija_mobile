import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/core/themes/app_colours.dart';
import 'package:tech_naija_fm/features/podcasts/providers/podcasts_provider.dart';
import 'package:tech_naija_fm/features/podcasts/widgets/podcast_list_item.dart';
import 'package:tech_naija_fm/models/episode.dart';
import 'episode_details_screen.dart';

class PodcastsScreen extends ConsumerStatefulWidget {
  const PodcastsScreen({super.key});

  @override
  ConsumerState<PodcastsScreen> createState() => _PodcastsScreenState();
}

class _PodcastsScreenState extends ConsumerState<PodcastsScreen> {
  void openEpisodeDetails(Episode episode) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => EpisodeDetailsScreen(episode: episode)));
  }

  @override
  Widget build(BuildContext context) {
    final podcastsAsyncValue = ref.watch(podcastsProvider);

    return Scaffold(
      backgroundColor: AppColours.primary,
      body: RefreshIndicator(
        onRefresh: () => ref.read(podcastsProvider.notifier).refresh(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                AppStrings.ui.podcastsHeader,
                style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 25),
            const Divider(color: Colors.white10, height: 1),
            Expanded(
              child: podcastsAsyncValue.when(
                data: (episodes) {
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: episodes.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final episode = episodes[index];
                      return GestureDetector(
                        onTap: () => openEpisodeDetails(episode),
                        child: PodcastListItem(episode: episode),
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator(color: Colors.green)),
                error: (error, stack) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 48),
                      const SizedBox(height: 16),
                      Text('Error: $error', style: const TextStyle(color: Colors.white)),
                      const SizedBox(height: 16),
                      ElevatedButton(onPressed: () => ref.read(podcastsProvider.notifier).refresh(), child: const Text('Try Again')),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
