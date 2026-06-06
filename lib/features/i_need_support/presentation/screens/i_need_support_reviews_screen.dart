import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tabtaba/core/theme/app_colors.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  int selectedFilter = 0;
  final List<String> filters = ['All Reviews', 'Most Recent', 'Positive', 'Critical'];

  final List<Map<String, dynamic>> reviews = [
    {
      'name': 'fatma alaa',
      'time': '2 days ago',
      'rating': 5,
      'text': 'The session was incredibly helpful. The therapist really listened and provided actionable steps for my anxiety. I feel much lighter after just one hour. Highly recommend this platform.',
      'likes': 24,
      'image': 'assets/profile/user.png',
    },
    {
      'name': 'yousif ahmed',
      'time': '1 week ago',
      'rating': 4,
      'text': 'Great experience overall. The interface is smooth and booking was very easy. I would have appreciated a bit more introductory material before the session started, but the quality of care was top-notch.',
      'likes': 12,
      'image': 'assets/profile/user.png',
    },
    {
      'name': 'Nada mostafa',
      'time': '2 weeks ago',
      'rating': 5,
      'text': 'Finally found a therapist who understands my cultural background. Tabtaba made it so easy to filter and find exactly what I needed. Five stars for sure.',
      'likes': 8,
      'image': 'assets/profile/user.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Reviews',
          style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Rating Summary Card
            Container(
              margin: EdgeInsets.all(20.w),
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    '4.9',
                    style: TextStyle(
                      fontSize: 56.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF064E3B),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) {
                      return Icon(Icons.star, color: AppColors.successGreen, size: 24.w);
                    }),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Based on 1,248 reviews',
                    style: TextStyle(color: AppColors.textGrey, fontSize: 14.sp),
                  ),
                  SizedBox(height: 20.h),

                  // Rating Bars
                  ...List.generate(5, (i) {
                    final rating = 5 - i;
                    final percentage = rating == 5 ? 0.85 : rating == 4 ? 0.08 : 0.03;
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Row(
                        children: [
                          Text(
                            '$rating',
                            style: TextStyle(fontSize: 13.sp, color: AppColors.textGrey, fontWeight: FontWeight.w500),
                            textAlign: TextAlign.right,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.r),
                              child: LinearProgressIndicator(
                                value: percentage,
                                backgroundColor: const Color(0xFFE8E8E8),
                                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.successGreen),
                                minHeight: 8.h,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          SizedBox(width: 20.w),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),

            // Filters
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SizedBox(
                height: 40.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filters.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedFilter;
                    return Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: GestureDetector(
                        onTap: () => setState(() => selectedFilter = index),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF064E3B) : const Color(0xFFE8E8E8),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Center(
                            child: Text(
                              filters[index],
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppColors.textDark,
                                fontWeight: FontWeight.w600,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 16.h),

            // Reviews List
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: reviews.map((r) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24.r,
                              backgroundColor: AppColors.primaryLight,
                              // backgroundImage: AssetImage(r['image']),
                              child: const Icon(Icons.person, color: AppColors.successGreen),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    r['name'],
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.successGreen,
                                    ),
                                  ),
                                  Text(
                                    r['time'],
                                    style: TextStyle(color: AppColors.textGrey, fontSize: 12.sp),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: List.generate(5, (i) {
                                return Icon(
                                  i < r['rating'] ? Icons.star : Icons.star_border,
                                  color: AppColors.successGreen,
                                  size: 16.w,
                                );
                              }),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          r['text'],
                          style: TextStyle(fontSize: 13.sp, color: AppColors.textDark, height: 1.5),
                        ),
                        SizedBox(height: 12.h),
                        Row(
                          children: [
                            Icon(Icons.thumb_up_outlined, color: AppColors.successGreen, size: 18.w),
                            SizedBox(width: 4.w),
                            Text(
                              '${r['likes']}',
                              style: TextStyle(color: AppColors.successGreen, fontSize: 13.sp, fontWeight: FontWeight.w600),
                            ),
                            SizedBox(width: 12.w),
                            Text(
                              'Helpful?',
                              style: TextStyle(color: AppColors.textGrey, fontSize: 13.sp),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 16.h),

            // View All Reviews
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View all reviews',
                      style: TextStyle(
                        color: const Color(0xFF064E3B),
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.arrow_forward, color: const Color(0xFF064E3B), size: 18.w),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
