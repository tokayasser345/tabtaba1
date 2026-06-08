import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/models/knowledge_item_model.dart';
import 'package:tabtaba/features/knowledge/presentation/screens/knowledge_detail_screen.dart';
import 'package:tabtaba/l10n/app_localizations.dart';
import 'package:shimmer/shimmer.dart';

class KnowledgeLibraryScreen extends StatefulWidget {
  const KnowledgeLibraryScreen({super.key});

  @override
  State<KnowledgeLibraryScreen> createState() => _KnowledgeLibraryScreenState();
}

class _KnowledgeLibraryScreenState extends State<KnowledgeLibraryScreen> {
  bool _isLoading = true;
  List<KnowledgeItemModel> _items = [];
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Article', 'Video'];

  @override
  void initState() {
    super.initState();
    _fetchKnowledge();
  }

  Future<void> _fetchKnowledge() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate loading
    if (!mounted) return;

    setState(() {
      _items = [
        KnowledgeItemModel(
          id: 1,
          title: 'Understanding Anxiety',
          description: 'A comprehensive guide to understanding anxiety disorders...',
          contentUrl: 'https://example.com/article1',
          thumbnailUrl: 'https://picsum.photos/400/300',
          contentType: 'Article',
          category: 'Mental Health',
          durationMinutes: 5,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          authorId: 'auth1',
          viewsCount: 120,
        ),
        KnowledgeItemModel(
          id: 2,
          title: 'Guided Meditation for Sleep',
          description: 'Relax your mind and body with this guided meditation.',
          contentUrl: 'https://example.com/video1',
          thumbnailUrl: 'https://picsum.photos/400/301',
          contentType: 'Video',
          category: 'Meditation',
          durationMinutes: 15,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          authorId: 'auth2',
          viewsCount: 340,
        ),
      ];

      if (_selectedCategory != 'All') {
        _items = _items.where((i) => i.contentType.toLowerCase() == _selectedCategory.toLowerCase()).toList();
      }
      _isLoading = false;
    });
  }

  void _onCategorySelected(String category) {
    setState(() => _selectedCategory = category);
    _fetchKnowledge();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)?.knowledgeLibrary ?? 'Knowledge Library',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Search Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search articles, videos...',
                    hintStyle: TextStyle(color: AppColors.textGrey, fontSize: 14.sp),
                    prefixIcon: const Icon(Icons.search, color: AppColors.textGrey),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // Categories
              SizedBox(
                height: 40.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = _selectedCategory == category;
                    return GestureDetector(
                      onTap: () => _onCategorySelected(category),
                      child: Container(
                        margin: EdgeInsets.only(right: 12.w),
                        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.border,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16.h),

              // Content List
              Expanded(
                child: _isLoading
                    ? _buildShimmerList()
                    : _items.isEmpty
                        ? const Center(child: Text('No content available.'))
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                            itemCount: _items.length,
                            itemBuilder: (context, index) {
                              final item = _items[index];
                              return _KnowledgeItemCard(item: item);
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: 120.h,
            margin: EdgeInsets.only(bottom: 16.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),
        );
      },
    );
  }
}

class _KnowledgeItemCard extends StatelessWidget {
  final KnowledgeItemModel item;

  const _KnowledgeItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final isVideo = item.contentType.toLowerCase() == 'video';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => KnowledgeDetailScreen(itemId: item.id),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Thumbnail
            Container(
              width: 100.w,
              height: 110.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                ),
                image: DecorationImage(
                  image: NetworkImage(item.thumbnailUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: isVideo
                  ? Center(
                      child: Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.play_arrow, color: Colors.white, size: 20.w),
                      ),
                    )
                  : null,
            ),
            // Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        item.category,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(Icons.remove_red_eye_outlined, size: 14.w, color: AppColors.textGrey),
                        SizedBox(width: 4.w),
                        Text(
                          '${item.viewsCount} views',
                          style: TextStyle(fontSize: 11.sp, color: AppColors.textGrey),
                        ),
                        const Spacer(),
                        Icon(
                          item.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          size: 18.w,
                          color: item.isBookmarked ? AppColors.primary : AppColors.textGrey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
