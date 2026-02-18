import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_naija_fm/core/constants/api_urls.dart';
import 'package:tech_naija_fm/core/mixins/error_handler_mixin.dart';
import 'package:tech_naija_fm/core/network/api_service.dart';
import 'package:tech_naija_fm/core/storage/hive_service.dart';
import 'package:tech_naija_fm/core/storage/storage_keys.dart';
import 'package:tech_naija_fm/models/episode.dart';

class PodcastsRepository with ErrorHandlerMixin {
  final ApiService _apiService;
  final HiveService _hiveService;

  PodcastsRepository(this._apiService, this._hiveService);

  List<Episode> getCachedEpisodes() {
    return _hiveService.getEpisodes(key: StorageKeys.podcasts);
  }

  Future<List<Episode>> fetchEpisodes({int page = 1, int pageSize = 20, String? query}) async {
    try {
      final Map<String, dynamic> queryParams = {'pageNumber': page, 'pageSize': pageSize};

      if (query != null && query.isNotEmpty) {
        queryParams['q'] = query;
      }

      final response = await _apiService.get(ApiUrls.episodes, queryParameters: queryParams);

      final List<dynamic> data = response.data['items'] as List<dynamic>;
      final episodes = data.map((json) => Episode.fromJson(json)).toList();

      // Cache first page of default results (no query) to support offline/fast start
      if (page == 1 && (query == null || query.isEmpty)) {
        await _hiveService.saveEpisodes(episodes, key: StorageKeys.podcasts);
      }

      return episodes;
    } catch (e, stack) {
      throw handleError(e, stack, '$runtimeType/fetchEpisodes');
    }
  }
}

final podcastsRepositoryProvider = Provider<PodcastsRepository>((ref) {
  return PodcastsRepository(DioApiService(), HiveService.instance);
});
