import 'package:hive_flutter/hive_flutter.dart';
import 'package:tech_naija_fm/core/storage/storage_boxes.dart';
import 'package:tech_naija_fm/core/storage/storage_keys.dart';
import 'package:tech_naija_fm/models/episode.dart';
import 'package:tech_naija_fm/models/guest.dart';

class HiveService {
  HiveService._();
  static final HiveService instance = HiveService._();

  Future<void> init() async {
    await Hive.initFlutter();
    await _openBoxes();
  }

  Future<void> _openBoxes() async {
    await Hive.openBox(StorageBoxes.appSettings);
    await Hive.openBox(StorageBoxes.cache);
  }

  dynamic get(String boxName, String key, {dynamic defaultValue}) {
    final box = Hive.box(boxName);
    return box.get(key, defaultValue: defaultValue);
  }

  Future<void> put(String boxName, String key, dynamic value) async {
    final box = Hive.box(boxName);
    await box.put(key, value);
  }

  bool get hasSeenOnboarding {
    return get(StorageBoxes.appSettings, StorageKeys.seenOnboarding, defaultValue: false);
  }

  Future<void> setOnboardingSeen() async {
    await put(StorageBoxes.appSettings, StorageKeys.seenOnboarding, true);
  }

  Future<void> saveEpisodes(List<Episode> episodes, {String key = StorageKeys.podcasts}) async {
    final List<Map<String, dynamic>> jsonList = episodes.map((e) => e.toJson()).toList();
    await put(StorageBoxes.cache, key, jsonList);
  }

  List<Episode> getEpisodes({String key = StorageKeys.podcasts}) {
    final dynamic data = get(StorageBoxes.cache, key);
    if (data == null) return [];
    try {
      final List<dynamic> list = data as List<dynamic>;
      return [
        for (final item in list)
          if (item is Map) Episode.fromJson(item.cast()),
      ];
    } catch (e) {
      return [];
    }
  }

  Future<void> saveGuests(List<Guest> guests) async {
    final List<Map<String, dynamic>> jsonList = guests.map((e) => e.toJson()).toList();
    await put(StorageBoxes.cache, StorageKeys.guests, jsonList);
  }

  List<Guest> getGuests() {
    final dynamic data = get(StorageBoxes.cache, StorageKeys.guests);
    if (data == null) return [];
    try {
      final List<dynamic> list = data as List<dynamic>;
      return [
        for (final item in list)
          if (item is Map) Guest.fromJson(item.cast()),
      ];
    } catch (e) {
      return [];
    }
  }
}
