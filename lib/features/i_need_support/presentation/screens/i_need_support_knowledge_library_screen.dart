import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/features/knowledge/presentation/screens/knowledge_detail_screen.dart';


/// Local fallback implementations because `features/knowledge/data/*`
/// is not present in this repository checkout.
class KnowledgeItemModel {
  final int id;
  final String title;
  final String thumbnailUrl;
  final String contentType;
  final int viewsCount;
  bool isBookmarked;
  bool isLiked;

  KnowledgeItemModel({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.contentType,
    required this.viewsCount,
    this.isBookmarked = false,
    this.isLiked = false,
  });
}

class KnowledgeLibraryResponse {
  final List<KnowledgeItemModel> knowledgeItems;
  final int totalPages;

  const KnowledgeLibraryResponse({
    required this.knowledgeItems,
    required this.totalPages,
  });
}

class KnowledgeService {
  Future<Map<String, dynamic>> getKnowledgeLibrary({
    required int pageNumber,
    required int pageSize,
  }) async {
    await Future.delayed(const Duration(milliseconds: 450));

    const totalPages = 3;
    final startIndex = (pageNumber - 1) * pageSize;
    final items = List.generate(pageSize, (i) {
      final id = startIndex + i + 1;
      return KnowledgeItemModel(
        id: id,
        title: 'Article #$id',
        thumbnailUrl: '',
        contentType: (id % 2 == 0) ? 'VIDEO' : 'ARTICLE',
        viewsCount: 100 + id,
      );
    });

    return {
      'success': true,
      'data': KnowledgeLibraryResponse(
        knowledgeItems: items,
        totalPages: totalPages,
      ),
    };
  }

  Future<bool> toggleBookmark(int id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    return true;
  }

  Future<bool> toggleLike(int id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    return true;
  }
}

class KnowledgeLibraryScreen extends StatefulWidget {
  const KnowledgeLibraryScreen({super.key});

  @override
  State<KnowledgeLibraryScreen> createState() => _KnowledgeLibraryScreenState();
}

class _KnowledgeLibraryScreenState extends State<KnowledgeLibraryScreen> {
  final KnowledgeService _knowledgeService = KnowledgeService();
  final ScrollController _scrollController = ScrollController();

  List<KnowledgeItemModel> _items = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  int _pageNumber = 1;
  bool _hasMoreData = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoadingMore &&
        _hasMoreData) {
      _fetchMoreData();
    }
  }

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
      _pageNumber = 1;
      _hasMoreData = true;
    });

    final result = await _knowledgeService.getKnowledgeLibrary(
      pageNumber: _pageNumber,
      pageSize: 10,
    );

    if (mounted) {
      setState(() {
        _isLoading = false;
        if (result['success'] == true) {
          final library = result['data'] as KnowledgeLibraryResponse;
          _items = library.knowledgeItems;
          _hasMoreData = _pageNumber < library.totalPages;
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message']?.toString() ?? 'Failed to load'),
            ),
          );
        }
      });
    }
  }

  Future<void> _fetchMoreData() async {
    setState(() => _isLoadingMore = true);
    _pageNumber++;

    final result = await _knowledgeService.getKnowledgeLibrary(
      pageNumber: _pageNumber,
      pageSize: 10,
    );

    if (mounted) {
      setState(() {
        _isLoadingMore = false;
        if (result['success'] == true) {
          final library = result['data'] as KnowledgeLibraryResponse;
          final List<KnowledgeItemModel> newItems = library.knowledgeItems;
          if (newItems.isEmpty) {
            _hasMoreData = false;
          } else {
            _items.addAll(newItems);
            if (newItems.length < 10) _hasMoreData = false;
          }
        }
      });
    }
  }

  void _toggleBookmark(KnowledgeItemModel item) async {
    setState(() => item.isBookmarked = !item.isBookmarked);
    final success = await _knowledgeService.toggleBookmark(item.id);
    if (!success && mounted) {
      setState(() => item.isBookmarked = !item.isBookmarked);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to bookmark item')));
    }
  }

  void _toggleLike(KnowledgeItemModel item) async {
    setState(() => item.isLiked = !item.isLiked);
    final success = await _knowledgeService.toggleLike(item.id);
    if (!success && mounted) {
      setState(() => item.isLiked = !item.isLiked);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to like item')));
    }
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
          childAspectRatio: 0.85,
        ),
        itemCount: 6,
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.verticalBackgroundGradient,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.textDark,
              size: 18,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.successGreen.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.menu_book_outlined,
              color: AppColors.successGreen,
              size: 28.w,
            ),
          ),
          centerTitle: true,
        ),
        body: RefreshIndicator(
          onRefresh: _fetchData,
          color: AppColors.successGreen,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Knowledge Library',
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Explore',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.successGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 20.h),

                      if (_isLoading)
                        _buildShimmerLoading()
                      else if (_items.isEmpty)
                        Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 50.h),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.menu_book,
                                  size: 80.w,
                                  color: Colors.grey.shade400,
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  'No articles found',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12.h,
                                crossAxisSpacing: 12.w,
                                childAspectRatio: 0.85,
                              ),
                          itemCount: _items.length,
                          itemBuilder: (context, index) {
                            final item = _items[index];
                            return _TopicCard(
                              item: item,
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      KnowledgeDetailScreen(itemId: item.id),
                                ),
                              ),
                              onBookmark: () => _toggleBookmark(item),
                              onLike: () => _toggleLike(item),
                            );
                          },
                        ),

                      if (_isLoadingMore)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.successGreen,
                            ),
                          ),
                        ),

                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final KnowledgeItemModel item;
  final VoidCallback onTap;
  final VoidCallback onBookmark;
  final VoidCallback onLike;

  const _TopicCard({
    required this.item,
    required this.onTap,
    required this.onBookmark,
    required this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            item.thumbnailUrl.isNotEmpty
                ? Image.network(
                    item.thumbnailUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        _buildFallbackImage(),
                  )
                : _buildFallbackImage(),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.1),
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.contentType.toUpperCase() == 'VIDEO'
                                  ? Icons.play_circle_outline
                                  : Icons.article_outlined,
                              color: Colors.white,
                              size: 12.w,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              item.contentType,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: onLike,
                            child: Icon(
                              item.isLiked
                                  ? Icons.favorite
                                  : Icons.favorite_outline,
                              color: item.isLiked ? Colors.red : Colors.white,
                              size: 20.w,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          GestureDetector(
                            onTap: onBookmark,
                            child: Icon(
                              item.isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_outline,
                              color: item.isBookmarked
                                  ? AppColors.primary
                                  : Colors.white,
                              size: 20.w,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          shadows: const [
                            Shadow(color: Colors.black26, blurRadius: 4),
                          ],
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(
                            Icons.remove_red_eye,
                            color: Colors.white70,
                            size: 12.w,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            '${item.viewsCount}',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFallbackImage() {
    return Container(
      color: Colors.grey.shade300,
      child: Center(
        child: Icon(Icons.image, size: 40.w, color: Colors.grey.shade400),
      ),
    );
  }
}
