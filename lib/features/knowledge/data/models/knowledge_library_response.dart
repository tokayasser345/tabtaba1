import 'knowledge_item_model.dart';

/// GET /api/Knowledge — KnowledgeLibraryResponse (PDF Page 16).
class KnowledgeLibraryResponse {
  const KnowledgeLibraryResponse({
    required this.knowledgeItems,
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
  });

  final List<KnowledgeItemModel> knowledgeItems;
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;

  factory KnowledgeLibraryResponse.fromJson(Map<String, dynamic> json) {
    final itemsRaw =
        json['KnowledgeItems'] ?? json['knowledgeItems'] ?? json['items'] ?? [];
    return KnowledgeLibraryResponse(
      knowledgeItems: itemsRaw is List
          ? itemsRaw
              .whereType<Map>()
              .map((e) => KnowledgeItemModel.fromJson(
                    Map<String, dynamic>.from(e),
                  ))
              .toList()
          : [],
      totalCount: _int(json['TotalCount'] ?? json['totalCount']),
      pageNumber: _int(json['PageNumber'] ?? json['pageNumber'], fallback: 1),
      pageSize: _int(json['PageSize'] ?? json['pageSize'], fallback: 10),
      totalPages: _int(json['TotalPages'] ?? json['totalPages']),
    );
  }

  static int _int(dynamic v, {int fallback = 0}) {
    if (v is int) return v;
    return int.tryParse(v?.toString() ?? '') ?? fallback;
  }
}
