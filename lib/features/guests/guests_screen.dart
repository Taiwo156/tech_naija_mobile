import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/strings/app_strings.dart';
import 'package:tech_naija_fm/themes/app_colours.dart';
import 'package:tech_naija_fm/features/guests/widgets/guest_card.dart';
import 'package:tech_naija_fm/features/guests/providers/guests_provider.dart';

class GuestsScreen extends ConsumerStatefulWidget {
  const GuestsScreen({super.key});

  @override
  ConsumerState<GuestsScreen> createState() => _GuestsScreenState();
}

class _GuestsScreenState extends ConsumerState<GuestsScreen> {
  @override
  Widget build(BuildContext context) {
    final guestsAsyncValue = ref.watch(guestsProvider);

    return Scaffold(
      backgroundColor: AppColours.primary,
      appBar: AppBar(
        backgroundColor: AppColours.primary,
        elevation: 0,
        title: Text(
          AppStrings.ui.meetGuests,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: AppColours.white),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: guestsAsyncValue.when(
              data: (guests) {
                if (guests.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.search_off, size: 64, color: AppColours.mutedForeground),
                        const SizedBox(height: 16),
                        const Text("No guests found", style: TextStyle(color: AppColours.white, fontSize: 18)),
                        const SizedBox(height: 8),
                        const Text("Try adjusting your search or filter", style: TextStyle(color: AppColours.mutedForeground)),
                      ],
                    ),
                  );
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: guests.length,
                  itemBuilder: (context, index) {
                    return GuestCard(guest: guests[index]);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator(color: AppColours.walkthroughGreen)),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: AppColours.error),
                    const SizedBox(height: 16),
                    Text('Error loading guests', style: const TextStyle(color: AppColours.error)),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => ref.refresh(guestsProvider),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColours.walkthroughGreen),
                      child: Text(AppStrings.actions.tryAgain),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
