import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/constants/app_assets.dart';
import 'package:tabtaba/core/models/knowledge_item_model.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

/// UI-only fallback implementations because `features/knowledge/data/*`
/// is not present in this repository checkout.
class KnowledgeService {
  Future<KnowledgeItemModel> getVideoDetails(int itemId) async {
    await Future.delayed(const Duration(milliseconds: 350));
    return KnowledgeItemModel(
      id: itemId,
      title: 'Article #$itemId',
      description:
          'This is a local fallback detail view (data layer is missing).',
      contentType: (itemId % 2 == 0) ? 'Video' : 'Article',
      category: 'Wellbeing',
      contentUrl: '',
      thumbnailUrl: '',
      viewsCount: 120 + itemId,
      isLiked: false,
      isBookmarked: false,
    );
  }

  Future<void> incrementViews(int itemId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  Future<bool> toggleLike(int itemId) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return true;
  }

  Future<bool> toggleBookmark(int itemId) async {
    await Future.delayed(const Duration(milliseconds: 120));
    return true;
  }
}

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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to like item')));
    }
  }

  void _toggleBookmark() async {
    if (_item == null) return;
    setState(() => _item!.isBookmarked = !_item!.isBookmarked);
    final success = await _knowledgeService.toggleBookmark(_item!.id);
    if (!success && mounted) {
      setState(() => _item!.isBookmarked = !_item!.isBookmarked); // revert
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to bookmark item')));
    }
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
          iconTheme: const IconThemeData(color: AppColors.textDark),
          title: const Text('Details', style: TextStyle(color: AppColors.textDark)),
          actions: _item == null
              ? null
              : [
                  IconButton(
                    icon: Icon(
                      _item!.isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
                      color: AppColors.primary,
                    ),
                    onPressed: _toggleBookmark,
                  ),
                  IconButton(
                    icon: Icon(
                      _item!.isLiked ? Icons.favorite : Icons.favorite_outline,
                      color: Colors.red,
                    ),
                    onPressed: _toggleLike,
                  ),
                ],
        ),
        body: SafeArea(
          child: _isLoading
              ? Center(child: CircularProgressIndicator(color: AppColors.primary))
              : _item == null
                  ? const Center(child: Text('Failed to load content details.'))
                  : SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTopRow(),
                          SizedBox(height: 24.h),
                          _buildContentPreview(),
                          SizedBox(height: 24.h),
                          _buildOverviewCards(),
                          SizedBox(height: 24.h),
                          _buildDescriptionSection(),
                          SizedBox(height: 24.h),
                          _buildLibraryButton(),
                        ],
                      ),
                    ),
        ),
      ),
    );
  }

  Widget _buildTopRow() {
    return Row(
      children: [
        _buildProfileImage(),
        const Spacer(),
        _buildLogo(),
        const Spacer(),
        _buildNotificationIcon(),
      ],
    );
  }

  Widget _buildContentPreview() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12.r,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: _item!.contentType.toUpperCase() == 'VIDEO'
                ? Container(
                    height: 200.h,
                    color: AppColors.textDark,
                    child: Center(
                      child: Icon(Icons.play_circle_fill, size: 72.w, color: Colors.white),
                    ),
                  )
                : Image.network(
                    _item!.thumbnailUrl.isNotEmpty
                        ? _item!.thumbnailUrl
                        : 'https://via.placeholder.com/400x200',
                    width: double.infinity,
                    height: 200.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 200.h,
                      color: Colors.grey.shade200,
                      child: Icon(Icons.image, size: 48.w, color: Colors.grey),
                    ),
                  ),
          ),
          SizedBox(height: 16.h),
          Text(
            _item!.title,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              _buildLabelChip(_item!.category),
              SizedBox(width: 10.w),
              _buildLabelChip(_item!.contentType),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCards() {
    final duration = _item!.durationMinutes ?? 0;
    final createdAt = _item!.createdAt != null
        ? '${_item!.createdAt!.day}/${_item!.createdAt!.month}/${_item!.createdAt!.year}'
        : '—';

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                title: 'Views',
                value: '${_item!.viewsCount}',
                unit: 'times',
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildStatCard(
                title: 'Duration',
                value: '$duration',
                unit: 'min',
                color: AppColors.white,
                isLight: true,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                title: 'Published',
                value: createdAt,
                unit: '',
                color: AppColors.white,
                isLight: true,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _buildStatCard(
                title: 'Author',
                value: _item!.authorId ?? 'Unknown',
                unit: '',
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDescriptionSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12.r,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overview',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textDark),
          ),
          SizedBox(height: 14.h),
          Text(
            _item!.description,
            style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildLibraryButton() => GreenButton(
        label: 'Back to library',
        onTap: () => Navigator.pop(context),
      );

  Widget _buildLabelChip(String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Text(
        value,
        style: TextStyle(color: AppColors.primary, fontSize: 12.sp, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String unit,
    required Color color,
    bool isLight = false,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: isLight
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8.r,
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isLight ? AppColors.textGrey : AppColors.white.withValues(alpha: 0.8),
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            '$value ${unit.isNotEmpty ? unit : ''}',
            style: TextStyle(
              color: isLight ? AppColors.textDark : AppColors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage() => CircleAvatar(
        radius: 25.r,
        backgroundColor: AppColors.primaryLight,
        child: Icon(Icons.person, color: AppColors.primary),
      );
  Widget _buildLogo() => Image.asset(AppAssets.logo, width: 100.w);
  Widget _buildNotificationIcon() => Icon(Icons.notifications_outlined, color: AppColors.textDark);
}
