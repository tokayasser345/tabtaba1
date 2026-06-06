import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/knowledge/data/models/knowledge_item_model.dart';
import 'package:tabtaba/features/knowledge/data/services/knowledge_service.dart';
import 'package:shimmer/shimmer.dart';

class KnowledgeDetailScreen extends StatefulWidget {
  final int itemId;
  const KnowledgeDetailScreen({super.key, required this.itemId});

  @override
  State<KnowledgeDetailScreen> createState() => _KnowledgeDetailScreenState();
}

class _KnowledgeDetailScreenState extends State<KnowledgeDetailScreen> {
  final KnowledgeService _knowledgeService = KnowledgeService();
  KnowledgeItemModel? _item;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchDetails();
    _incrementViews();
  }

  Future<void> _fetchDetails() async {
    final item = await _knowledgeService.getVideoDetails(widget.itemId);
    if (mounted) {
      setState(() {
        _item = item;
        _isLoading = false;
      });
    }
  }

  Future<void> _incrementViews() async {
    await _knowledgeService.incrementViews(widget.itemId);
  }

  void _toggleLike() async {
    if (_item == null) return;
    setState(() => _item!.isLiked = !_item!.isLiked);
    final success = await _knowledgeService.toggleLike(_item!.id);
    if (!success && mounted) {
      setState(() => _item!.isLiked = !_item!.isLiked); // revert
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to like item')));
    }
  }

  void _toggleBookmark() async {
    if (_item == null) return;
    setState(() => _item!.isBookmarked = !_item!.isBookmarked);
    final success = await _knowledgeService.toggleBookmark(_item!.id);
    if (!success && mounted) {
      setState(() => _item!.isBookmarked = !_item!.isBookmarked); // revert
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to bookmark item')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Details', style: TextStyle(color: AppColors.textDark)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        actions: _item == null ? null : [
          IconButton(
            icon: Icon(_item!.isBookmarked ? Icons.bookmark : Icons.bookmark_outline, color: AppColors.primary),
            onPressed: _toggleBookmark,
          ),
          IconButton(
            icon: Icon(_item!.isLiked ? Icons.favorite : Icons.favorite_outline, color: Colors.red),
            onPressed: _toggleLike,
          ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: AppColors.primary))
          : _item == null
              ? const Center(child: Text('Failed to load content details.'))
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Video Player Placeholder or Article Header
                      Container(
                        width: double.infinity,
                        height: 220.h,
                        color: Colors.black87,
                        child: _item!.contentType.toUpperCase() == 'VIDEO'
                            ? Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.play_circle_fill, color: Colors.white, size: 64.w),
                                    SizedBox(height: 8.h),
                                    Text('Video Player Placeholder', style: TextStyle(color: Colors.white)),
                                    Text(_item!.contentUrl, style: TextStyle(color: Colors.white54, fontSize: 10.sp)),
                                  ],
                                ),
                              )
                            : Image.network(
                                _item!.thumbnailUrl.isNotEmpty ? _item!.thumbnailUrl : 'https://via.placeholder.com/400x200',
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Icon(Icons.image, size: 50.w, color: Colors.grey),
                              ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                  child: Text(
                                    _item!.category.toUpperCase(),
                                    style: TextStyle(color: AppColors.primary, fontSize: 10.sp, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const Spacer(),
                                Icon(Icons.remove_red_eye, color: Colors.grey, size: 16.w),
                                SizedBox(width: 4.w),
                                Text('${_item!.viewsCount} views', style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              _item!.title,
                              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
                            ),
                            SizedBox(height: 16.h),
                            const Divider(),
                            SizedBox(height: 16.h),
                            Text(
                              _item!.description,
                              style: TextStyle(fontSize: 15.sp, color: AppColors.textGrey, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
