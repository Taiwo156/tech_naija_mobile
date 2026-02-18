class Guest {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String name;
  final String? bio;
  final String? profilePictureUrl;
  final String? headShotUrl;
  final String? title;
  final String? linkedIn;
  final String? gitHub;
  final String? company;
  final String? location;
  final String? category;

  Guest({
    required this.id,
    this.createdAt,
    this.updatedAt,
    required this.name,
    this.bio,
    this.profilePictureUrl,
    this.headShotUrl,
    this.title,
    this.linkedIn,
    this.gitHub,
    this.company,
    this.location,
    this.category,
  });

  factory Guest.fromJson(Map<String, dynamic> json) {
    return Guest(
      id: json['id'] as int? ?? 0,
      createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
      name: json['name'] as String,
      bio: json['bio'] as String?,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      headShotUrl: json['headShotUrl'] as String?,
      title: json['title'] as String?,
      linkedIn: json['linkedIn'] as String?,
      gitHub: json['gitHub'] as String?,
    );
  }

  String get role => title ?? '';
  String get imageUrl => headShotUrl ?? profilePictureUrl ?? 'https://via.placeholder.com/150';
  Map<String, String> get socialLinks {
    final Map<String, String> links = {};
    if (linkedIn != null && linkedIn!.isNotEmpty) links['linkedin'] = linkedIn!;
    if (gitHub != null && gitHub!.isNotEmpty) links['github'] = gitHub!;
    return links;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'name': name,
      'bio': bio,
      'profilePictureUrl': profilePictureUrl,
      'headShotUrl': headShotUrl,
      'title': title,
      'linkedIn': linkedIn,
      'gitHub': gitHub,
    };
  }
}
