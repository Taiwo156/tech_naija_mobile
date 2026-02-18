import 'package:flutter_riverpod/legacy.dart' show StateNotifier;
import 'package:tech_naija_fm/core/network/request_response.dart';
import 'package:tech_naija_fm/features/home/providers/home_state.dart';
import 'package:tech_naija_fm/features/home/repositories/home_repository.dart';
import 'package:tech_naija_fm/models/event.dart';

class HomeNotifier extends StateNotifier<HomeState> {
  final HomeRepository _repository;

  HomeNotifier(this._repository) : super(HomeState()) {
    initialize();
  }

  Future<void> initialize() async {
    // 1. Show cached data immediately if available
    final cachedEpisodes = _repository.getCachedLatestEpisodes();
    final events = dummyEvents;

    if (cachedEpisodes.isNotEmpty) {
      state = state.copyWith(isLoading: false, latestEpisodes: cachedEpisodes, latestEvents: events);
    } else {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    // 2. Fetch fresh data in background
    try {
      final episodes = await _repository.fetchLatestEpisodes();
      state = state.copyWith(isLoading: false, latestEpisodes: episodes, latestEvents: events, errorMessage: null);
    } catch (e) {
      // Only show error if we have no data
      if (cachedEpisodes.isEmpty) {
        String message = e.toString();
        if (e is RequestResponse) {
          message = e.message;
        }
        state = state.copyWith(isLoading: false, errorMessage: message);
      }
    }
  }

  Future<void> refresh() async {
    await initialize();
  }
}
