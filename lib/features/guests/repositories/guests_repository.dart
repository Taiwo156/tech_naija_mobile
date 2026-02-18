import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/api_urls.dart';
import 'package:tech_naija_fm/core/mixins/error_handler_mixin.dart';
import 'package:tech_naija_fm/core/network/api_service.dart';
import 'package:tech_naija_fm/core/storage/hive_service.dart';

import 'package:tech_naija_fm/models/guest.dart';

class GuestsRepository with ErrorHandlerMixin {
  final ApiService _apiService;
  final HiveService _hiveService;

  GuestsRepository(this._apiService, this._hiveService);

  List<Guest> getCachedGuests() {
    return _hiveService.getGuests();
  }

  Future<List<Guest>> fetchGuests() async {
    try {
      final response = await _apiService.get(ApiUrls.guests);
      final List<dynamic> data = response.data['items'] as List<dynamic>;
      final guests = data.map((json) => Guest.fromJson(json)).toList();

      await _hiveService.saveGuests(guests);
      return guests;
    } catch (e, stack) {
      throw handleError(e, stack, '$runtimeType/fetchGuests');
    }
  }
}

final guestsRepositoryProvider = Provider<GuestsRepository>((ref) {
  return GuestsRepository(DioApiService(), HiveService.instance);
});
