import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/features/podcasts/repositories/podcasts_repository.dart';
import 'package:tech_naija_fm/models/episode.dart';
import 'package:tech_naija_fm/models/podcast_category.dart';

class PodcastsNotifier extends AsyncNotifier<List<Episode>> {
  int _page = 1;
  final int _pageSize = 50;
  bool _hasMore = true;
  String _searchQuery = '';
  PodcastCategory _selectedCategory = PodcastCategory.all;

  Timer? _debounceTimer;

  bool get hasMore => _hasMore;

  @override
  FutureOr<List<Episode>> build() {
    final repository = ref.read(podcastsRepositoryProvider);
    final cached = repository.getCachedEpisodes();

    // Always try to fetch fresh data
    final fetchFuture = _fetchEpisodes(page: 1);

    // If we have cached data, return it immediately and update later
    if (cached.isNotEmpty) {
      fetchFuture
          .then((data) {
            state = AsyncData(data);
          })
          .catchError((e, s) {
            // If fetch fails, keep showing cached data but maybe log error?
            // Or if we strictly want to show error state?
            // Usually keeping stale data is better than error.
          });
      return cached;
    }

    // Otherwise wait for fetch
    return fetchFuture;
  }

  Future<List<Episode>> _fetchEpisodes({required int page}) async {
    final repository = ref.read(podcastsRepositoryProvider);
    final episodes = await repository.fetchEpisodes(page: page, pageSize: _pageSize, query: _searchQuery);

    if (episodes.length < _pageSize) {
      _hasMore = false;
    } else {
      _hasMore = true;
    }
    return episodes;
  }

  Future<void> loadMore() async {
    if (state.isLoading || !_hasMore) return;

    try {
      final newEpisodes = await _fetchEpisodes(page: _page + 1);
      _page++;

      final currentEpisodes = state.value ?? [];
      state = AsyncData([...currentEpisodes, ...newEpisodes]);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> refresh() async {
    _page = 1;
    _hasMore = true;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchEpisodes(page: 1));
  }

  void setSearchQuery(String query) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (_searchQuery == query) return;
      _searchQuery = query;
      refresh();
    });
  }

  void setCategory(PodcastCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
  }
}

final podcastsProvider = AsyncNotifierProvider<PodcastsNotifier, List<Episode>>(PodcastsNotifier.new);
