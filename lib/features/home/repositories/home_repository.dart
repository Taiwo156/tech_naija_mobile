import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/api_urls.dart';
import 'package:tech_naija_fm/core/mixins/error_handler_mixin.dart';
import 'package:tech_naija_fm/core/network/api_service.dart';
import 'package:tech_naija_fm/core/storage/hive_service.dart';
import 'package:tech_naija_fm/core/storage/storage_keys.dart';
import 'package:tech_naija_fm/models/episode.dart';

class HomeRepository with ErrorHandlerMixin {
  final ApiService _apiService;
  final HiveService _hiveService;

  HomeRepository(this._apiService, this._hiveService);

  List<Episode> getCachedLatestEpisodes() {
    return _hiveService.getEpisodes(key: StorageKeys.homeEpisodes);
  }

  Future<List<Episode>> fetchLatestEpisodes() async {
    try {
      final response = await _apiService.get(ApiUrls.episodes, queryParameters: {'pageSize': 6});
      final List<dynamic> data = response.data['items'] as List<dynamic>;
      final episodes = data.map((json) => Episode.fromJson(json)).toList();

      await _hiveService.saveEpisodes(episodes, key: StorageKeys.homeEpisodes);
      return episodes;
    } catch (e, stack) {
      throw handleError(e, stack, '$runtimeType/fetchLatestEpisodes');
    }
  }
}

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(DioApiService(), HiveService.instance);
});
