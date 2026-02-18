import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/features/guests/repositories/guests_repository.dart';
import 'package:tech_naija_fm/models/guest.dart';

class GuestsNotifier extends AsyncNotifier<List<Guest>> {
  @override
  FutureOr<List<Guest>> build() {
    final repository = ref.read(guestsRepositoryProvider);
    final cached = repository.getCachedGuests();

    final fetchFuture = _fetchGuests();

    if (cached.isNotEmpty) {
      fetchFuture
          .then((data) {
            state = AsyncData(data);
          })
          .catchError((e, s) {
            // Keep showing cached data
          });
      return cached;
    }

    return fetchFuture;
  }

  Future<List<Guest>> _fetchGuests() async {
    final repository = ref.read(guestsRepositoryProvider);
    return repository.fetchGuests();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchGuests());
  }
}

final guestsProvider = AsyncNotifierProvider<GuestsNotifier, List<Guest>>(() {
  return GuestsNotifier();
});
