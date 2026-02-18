import 'package:flutter_riverpod/legacy.dart' show StateNotifierProvider;
import 'package:tech_naija_fm/features/home/providers/home_notifier.dart';
import 'package:tech_naija_fm/features/home/providers/home_state.dart';
import 'package:tech_naija_fm/features/home/repositories/home_repository.dart';

export 'home_notifier.dart';
export 'home_state.dart';

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return HomeNotifier(repository);
});
