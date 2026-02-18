import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/services/url_launcher_service.dart';
import 'package:tech_naija_fm/core/themes/app_colours.dart';
import 'package:tech_naija_fm/features/podcasts/episode_details_screen.dart';
import 'package:tech_naija_fm/features/podcasts/providers/podcasts_provider.dart';
import 'package:tech_naija_fm/models/episode.dart';
import 'package:tech_naija_fm/models/guest.dart';

class GuestDetailsScreen extends ConsumerWidget {
  final Guest guest;

  const GuestDetailsScreen({super.key, required this.guest});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final podcastsAsync = ref.watch(podcastsProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(backgroundColor: Colors.black, expandedHeight: 0, floating: true, pinned: true, title: const Text('Guest Profile'), centerTitle: true),
          SliverToBoxAdapter(child: _GuestProfileHeader(guest: guest)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: podcastsAsync.when(
                data: (allEpisodes) {
                  final guestEpisodes = allEpisodes.where((e) => e.guestId == guest.id).toList();
                  return Text(
                    'Episodes (${guestEpisodes.length})',
                    style: const TextStyle(color: AppColours.white, fontSize: 18, fontWeight: FontWeight.bold),
                  );
                },
                loading: () => const Text(
                  'Episodes (...)',
                  style: TextStyle(color: AppColours.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                error: (_, _) => const Text(
                  'Episodes',
                  style: TextStyle(color: AppColours.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          podcastsAsync.when(
            data: (allEpisodes) {
              final episodes = allEpisodes.where((e) => e.guestId == guest.id).toList();
              if (episodes.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text('No episodes found for this guest', style: TextStyle(color: AppColours.mutedForeground)),
                    ),
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final episode = episodes[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: _GuestEpisodeTile(episode: episode),
                  );
                }, childCount: episodes.length),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Center(child: CircularProgressIndicator(color: Colors.green)),
              ),
            ),
            error: (error, _) => SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Center(
                  child: Text('Error loading episodes: $error', style: const TextStyle(color: Colors.red)),
                ),
              ),
            ),
          ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
        ],
      ),
    );
  }
}

class _GuestProfileHeader extends StatelessWidget {
  final Guest guest;

  const _GuestProfileHeader({required this.guest});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColours.walkthroughGreen.withValues(alpha: 0.1), Colors.transparent],
                ),
              ),
            ),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColours.walkthroughGreen.withValues(alpha: 0.3), width: 4),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.5), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: guest.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: AppColours.navBarBackground),
                  errorWidget: (context, url, error) => const Icon(Icons.person, color: AppColours.white),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: AppColours.walkthroughGreen, shape: BoxShape.circle),
                child: const Icon(Icons.check, color: AppColours.white, size: 16),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          guest.name,
          style: const TextStyle(color: AppColours.white, fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          guest.role,
          style: const TextStyle(color: AppColours.mutedForeground, fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (guest.company != null && guest.company!.isNotEmpty) ...[
              const Icon(Icons.business, size: 16, color: AppColours.mutedForeground),
              const SizedBox(width: 4),
              Text(guest.company!, style: const TextStyle(color: AppColours.mutedForeground)),
              const SizedBox(width: 16),
            ],
            if (guest.location != null && guest.location!.isNotEmpty) ...[
              const Icon(Icons.location_on, size: 16, color: AppColours.mutedForeground),
              const SizedBox(width: 4),
              Text(guest.location!, style: const TextStyle(color: AppColours.mutedForeground)),
            ],
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (guest.socialLinks.containsKey('twitter')) _SocialButton(icon: Icons.alternate_email, url: guest.socialLinks['twitter']!),
            if (guest.socialLinks.containsKey('linkedin')) _SocialButton(icon: Icons.business, url: guest.socialLinks['linkedin']!),
            if (guest.socialLinks.containsKey('website')) _SocialButton(icon: Icons.language, url: guest.socialLinks['website']!),
            if (guest.socialLinks.containsKey('github')) _SocialButton(icon: Icons.code, url: guest.socialLinks['github']!),
          ],
        ),
        if (guest.bio != null && guest.bio!.isNotEmpty) ...[
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'About',
                  style: TextStyle(color: AppColours.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(guest.bio!, style: const TextStyle(color: AppColours.mutedForeground, height: 1.5)),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String url;

  const _SocialButton({required this.icon, required this.url});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: IconButton(
        onPressed: () => UrlLauncherService().launchUrl(url),
        icon: Icon(icon, color: AppColours.mutedForeground),
        style: IconButton.styleFrom(
          backgroundColor: AppColours.white.withValues(alpha: 0.05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: AppColours.white.withValues(alpha: 0.1)),
          ),
        ),
      ),
    );
  }
}

class _GuestEpisodeTile extends StatelessWidget {
  final Episode episode;

  const _GuestEpisodeTile({required this.episode});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColours.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColours.white.withValues(alpha: 0.1)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => EpisodeDetailsScreen(episode: episode)));
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CachedNetworkImage(
                        imageUrl: episode.imageUrl,
                        height: 60,
                        width: 60,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(color: AppColours.navBarBackground),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: AppColours.walkthroughGreen, shape: BoxShape.circle),
                        child: const Icon(Icons.play_arrow, size: 12, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        episode.title,
                        style: const TextStyle(color: AppColours.white, fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(episode.fullFormattedDate, style: const TextStyle(color: AppColours.mutedForeground, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
