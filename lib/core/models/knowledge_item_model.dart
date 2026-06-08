/// Knowledge library item — nested in KnowledgeLibraryResponse / KnowledgeDetailsDTO.
class KnowledgeItemModel {
  KnowledgeItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.contentType,
    required this.category,
    required this.contentUrl,
    required this.thumbnailUrl,
    required this.viewsCount,
    this.durationMinutes,
    this.createdAt,
    this.authorId,
    this.isBookmarked = false,
    this.isLiked = false,
    this.videoUrl,
    this.shareUrl,
  });

  final int id;
  final String title;
  final String description;
  final String contentType;
  final String category;
  final String contentUrl;
  final String thumbnailUrl;
  final int viewsCount;
  final int? durationMinutes;
  final DateTime? createdAt;
  final String? authorId;
  bool isBookmarked;
  bool isLiked;
  final String? videoUrl;
  final String? shareUrl;

  factory KnowledgeItemModel.fromJson(Map<String, dynamic> json) {
    return KnowledgeItemModel(
      id: _int(json['Id'] ?? json['id']),
      title: (json['Title'] ?? json['title'] ?? '').toString(),
      description: (json['Description'] ?? json['description'] ?? '').toString(),
      contentType:
          (json['ContentType'] ?? json['contentType'] ?? 'Article').toString(),
      category: (json['Category'] ?? json['category'] ?? '').toString(),
      contentUrl: (json['ContentUrl'] ??
              json['contentUrl'] ??
              json['VideoUrl'] ??
              json['videoUrl'] ??
              '')
          .toString(),
      thumbnailUrl:
          (json['ThumbnailUrl'] ?? json['thumbnailUrl'] ?? json['ImageUrl'] ?? json['imageUrl'] ?? '')
              .toString(),
      viewsCount: _int(json['Views'] ?? json['views'] ?? json['ViewsCount'] ?? json['viewsCount']),
      durationMinutes: _nullableInt(json['DurationMinutes'] ?? json['durationMinutes']),
      createdAt: _dateTime(json['CreatedAt'] ?? json['createdAt']),
      authorId: (json['AuthorId'] ?? json['authorId'])?.toString(),
      isBookmarked: json['IsBookmarked'] ?? json['isBookmarked'] ?? false,
      isLiked: json['IsLiked'] ?? json['isLiked'] ?? false,
      videoUrl: (json['VideoUrl'] ?? json['videoUrl'])?.toString(),
      shareUrl: (json['ShareUrl'] ?? json['shareUrl'])?.toString(),
    );
  }

  static int _int(dynamic v) {
    if (v is int) return v;
    return int.tryParse(v?.toString() ?? '') ?? 0;
  }

  static int? _nullableInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    return int.tryParse(v.toString());
  }

  static DateTime? _dateTime(dynamic v) {
    if (v is DateTime) return v;
    if (v is String) return DateTime.tryParse(v);
    return null;
  }
}
