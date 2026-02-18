import 'package:tech_naija_fm/models/episode.dart';
import 'package:tech_naija_fm/models/event.dart';

class HomeState {
  final bool isLoading;
  final List<Episode> latestEpisodes;
  final List<Event> latestEvents;
  final String? errorMessage;

  HomeState({this.isLoading = false, this.latestEpisodes = const [], this.latestEvents = const [], this.errorMessage});

  HomeState copyWith({bool? isLoading, List<Episode>? latestEpisodes, List<Event>? latestEvents, String? errorMessage}) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      latestEpisodes: latestEpisodes ?? this.latestEpisodes,
      latestEvents: latestEvents ?? this.latestEvents,
      errorMessage: errorMessage,
    );
  }
}
