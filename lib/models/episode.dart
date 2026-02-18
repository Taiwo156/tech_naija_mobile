import 'package:intl/intl.dart';

class Episode {
  final int id;
  final String title;
  final String slug;
  final String episodeNo;
  final DateTime releaseDate;
  final String imageUrl;
  final String duration;
  final int totalViews;
  final int totalLikes;
  final bool isPublished;
  final int hostId;
  final String hostName;
  final int guestId;
  final String guestName;
  final String videoUrl;
  final String? category;
  final String description;
  final String shortDescription;
  final String eventDateString;
  final List<String> tags;

  Episode({
    required this.id,
    required this.title,
    required this.slug,
    required this.episodeNo,
    required this.releaseDate,
    required this.imageUrl,
    required this.duration,
    required this.totalViews,
    required this.totalLikes,
    required this.isPublished,
    required this.hostId,
    required this.hostName,
    required this.guestId,
    required this.guestName,
    required this.videoUrl,
    this.category,
    required this.description,
    required this.shortDescription,
    required this.eventDateString,
    this.tags = const [],
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      episodeNo: json['episodeNo'] as String? ?? '',
      releaseDate: DateTime.tryParse(json['publishedDate'] as String? ?? '') ?? DateTime.now(),
      imageUrl: json['imageUrl'] as String? ?? '',
      duration: json['durationInSeconds']?.toString() ?? '',
      totalViews: json['totalViews'] as int? ?? 0,
      totalLikes: json['totalLikes'] as int? ?? 0,
      isPublished: json['isPublished'] as bool? ?? false,
      hostId: json['hostId'] as int? ?? 0,
      hostName: json['hostName'] as String? ?? '',
      guestId: json['guestId'] as int? ?? 0,
      guestName: json['guestName'] as String? ?? '',
      videoUrl: json['videoUrl'] as String? ?? '',
      category: json['category'] as String?,
      description: json['description'] as String? ?? '',
      shortDescription: json['shortDescription'] as String? ?? '',
      eventDateString: json['eventDateString'] as String? ?? '',
      tags: [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'slug': slug,
      'episodeNo': episodeNo,
      'publishedDate': releaseDate.toIso8601String(),
      'imageUrl': imageUrl,
      'durationInSeconds': duration,
      'totalViews': totalViews,
      'totalLikes': totalLikes,
      'isPublished': isPublished,
      'hostId': hostId,
      'hostName': hostName,
      'guestId': guestId,
      'guestName': guestName,
      'videoUrl': videoUrl,
      'category': category,
      'description': description,
      'shortDescription': shortDescription,
      'eventDateString': eventDateString,
      'tags': tags,
    };
  }

  String get fullFormattedDate => DateFormat('MMMM d, y').format(releaseDate);
}
