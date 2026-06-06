import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'i_need_support_doctor_profile_screen.dart';
import 'package:tabtaba/features/i_need_support/data/models/therapist_profile_model.dart';

class TherapistsListScreen extends StatefulWidget {
  final bool hideBottomNav;
  const TherapistsListScreen({super.key, this.hideBottomNav = false});

  @override
  State<TherapistsListScreen> createState() => _TherapistsListScreenState();
}

class _TherapistsListScreenState extends State<TherapistsListScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  int _selectedFilterIndex = 0;
  String _searchQuery = "";
  bool _isLoading = true;

  final List<String> _filters = [
    'All Specialists',
    'Anxiety',
    'Depression',
    'ADHD',
    'OCD',
    'Autism'
  ];

  // API-ready Data Structure
  final List<Map<String, dynamic>> _allTherapists = [
    {
      'id': '1',
      'therapistGuid': 'guid-1',
      'name': 'Dr. Rana Hassan',
      'title': 'Psychiatrist',
      'rating': 4.9,
      'reviews_count': 124,
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
      'specialties': ['MOOD DISORDERS', 'ANXIETY', 'ADHD'],
      'is_available': true,
    },
    {
      'id': '2',
      'therapistGuid': 'guid-2',
      'name': 'Dr. Amira El-Saai',
      'title': 'Child Psychiatrist',
      'rating': 4.8,
      'reviews_count': 89,
      'image': 'https://randomuser.me/api/portraits/women/68.jpg',
      'specialties': ['ADOLESCENT', 'DEPRESSION', 'AUTISM'],
      'is_available': true,
    },
    {
      'id': '3',
      'therapistGuid': 'guid-3',
      'name': 'Dr. Sherif Mansour',
      'title': 'Senior Consultant',
      'rating': 5.0,
      'reviews_count': 210,
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
      'specialties': ['CBT THERAPY', 'FAMILY', 'ANXIETY'],
      'is_available': false,
    },
  ];

  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    
    // Simulate initial loading
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredTherapists {
    return _allTherapists.where((therapist) {
      // 1. Filter by specialty
      bool matchesFilter = true;
      if (_selectedFilterIndex != 0) {
        String selectedTag = _filters[_selectedFilterIndex].toUpperCase();
        matchesFilter = (therapist['specialties'] as List).any((s) => s.contains(selectedTag));
      }

      // 2. Filter by search query
      bool matchesSearch = true;
      if (_searchQuery.isNotEmpty) {
        String query = _searchQuery.toLowerCase();
        bool nameMatches = therapist['name'].toString().toLowerCase().contains(query);
        bool specialtyMatches = (therapist['specialties'] as List).any((s) => s.toString().toLowerCase().contains(query));
        matchesSearch = nameMatches || specialtyMatches;
      }

      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final displayList = _filteredTherapists;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.verticalBackgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildSearchBar(),
              _buildFilterChips(),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: _isLoading 
                    ? _buildShimmerLoading() 
                    : displayList.isEmpty 
                      ? _buildNoResults() 
                      : _buildTherapistsList(displayList),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: widget.hideBottomNav
          ? null
          : buildBottomNav(context, 2, isTherapist: false),
    );
  }

  // ─── SEARCH BAR ─────────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        height: 54.h,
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
            Icon(Icons.search, color: AppColors.textGrey, size: 22.w),
            SizedBox(width: 12.w),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val),
                style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                decoration: InputDecoration(
                  hintText: 'Search by name or condition...',
                  hintStyle: TextStyle(color: AppColors.textGrey, fontSize: 14.sp),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            if (_searchQuery.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _searchController.clear();
                  setState(() => _searchQuery = "");
                },
                child: Icon(Icons.close_rounded, color: AppColors.textGrey, size: 20.w),
              ),
          ],
        ),
      ),
    );
  }

  // ─── FILTER CHIPS ───────────────────────────────────────────────────────────
  Widget _buildFilterChips() {
    return SizedBox(
      height: 40.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final isSelected = index == _selectedFilterIndex;
          return Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilterIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.borderLight,
                    width: 1,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textGrey,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── THERAPISTS LIST ────────────────────────────────────────────────────────
  Widget _buildTherapistsList(List<Map<String, dynamic>> list) {
    return ListView.builder(
      key: const ValueKey('therapists_list'),
      padding: EdgeInsets.all(16.w),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return _buildTherapistCard(list[index]);
      },
    );
  }

  Widget _buildTherapistCard(Map<String, dynamic> therapist) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTherapistAvatar(therapist['image'], therapist['is_available']),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            therapist['name'],
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        _buildRatingBadge(therapist['rating']),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      therapist['title'],
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13.sp),
                    ),
                    SizedBox(height: 12.h),
                    _buildSpecialtyTags(therapist['specialties']),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          _buildBookButton(therapist),
        ],
      ),
    );
  }

  Widget _buildTherapistAvatar(String imageUrl, bool isAvailable) {
    return Stack(
      children: [
        Container(
          width: 64.w,
          height: 64.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryLight, width: 2),
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        if (isAvailable)
          Positioned(
            right: 2.w,
            bottom: 2.w,
            child: Container(
              width: 14.w,
              height: 14.w,
              decoration: BoxDecoration(
                color: AppColors.successGreen,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildRatingBadge(double rating) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, color: AppColors.primary, size: 16.w),
          SizedBox(width: 4.w),
          Text(
            rating.toString(),
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialtyTags(List specialties) {
    return Wrap(
      spacing: 6.w,
      runSpacing: 6.h,
      children: specialties.map<Widget>((label) {
        final isHighlight = ['ADHD', 'AUTISM'].contains(label.toString().toUpperCase());
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
            color: isHighlight ? AppColors.primary : AppColors.greyBg2,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isHighlight ? Colors.white : AppColors.textGrey1,
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBookButton(Map<String, dynamic> therapist) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton(
        onPressed: () {
          // Create a Therapist model from the map to pass to the profile screen
          final doctor = Therapist.fromJson(therapist);
          
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DoctorProfileScreen(doctor: doctor),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        ),
        child: Text(
          'BOOK APPOINTMENT',
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
      ),
    );
  }

  // ─── SHIMMER LOADING ───────────────────────────────────────────────────────
  Widget _buildShimmerLoading() {
    return ListView.builder(
      key: const ValueKey('shimmer_loading'),
      padding: EdgeInsets.all(16.w),
      itemCount: 3,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _shimmerController,
          builder: (context, child) {
            return Container(
              margin: EdgeInsets.only(bottom: 16.h),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      _shimmerBox(64.w, 64.w, isCircle: true),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _shimmerBox(120.w, 16.h),
                                _shimmerBox(40.w, 20.h),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            _shimmerBox(80.w, 12.h),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                _shimmerBox(50.w, 18.h, radius: 8.r),
                                SizedBox(width: 8.w),
                                _shimmerBox(50.w, 18.h, radius: 8.r),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  _shimmerBox(double.infinity, 44.h, radius: 12.r),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _shimmerBox(double width, double height, {bool isCircle = false, double radius = 4}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isCircle ? width / 2 : radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.greyBg3,
            AppColors.greyBg4.withValues(alpha: 0.5),
            AppColors.greyBg3,
          ],
          stops: [
            0.0,
            _shimmerController.value,
            1.0,
          ],
        ),
      ),
    );
  }

  // ─── NO RESULTS ────────────────────────────────────────────────────────────
  Widget _buildNoResults() {
    return Center(
      key: const ValueKey('no_results'),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.search_off_rounded, size: 64.w, color: AppColors.primary),
          ),
          SizedBox(height: 24.h),
          Text(
            'No Specialists Found',
            style: TextStyle(fontSize: 18.sp, color: AppColors.textDark, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              'We couldn\'t find any therapists matching your current search or filters.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: AppColors.textGrey, height: 1.5),
            ),
          ),
          SizedBox(height: 32.h),
          SizedBox(
            width: 160.w,
            child: OutlinedButton(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = "";
                  _selectedFilterIndex = 0;
                });
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(
                'Reset Filters',
                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
