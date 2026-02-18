import 'package:flutter_riverpod/legacy.dart' show StateNotifierProvider, StateNotifier;

class DashboardNotifier extends StateNotifier<int> {
  DashboardNotifier() : super(0);

  void setIndex(int index) => state = index;

  void goToHome() => state = 0;
  void goToPodcasts() => state = 1;
  void goToEvents() => state = 3;
}

final dashboardProvider = StateNotifierProvider<DashboardNotifier, int>((ref) {
  return DashboardNotifier();
});
