import 'package:flutter/material.dart';
import 'i_need_support_checkout_screen.dart'; // تأكد من استيراد الشاشة الصحيحة

class SubscriptionPlansScreen extends StatefulWidget {
  const SubscriptionPlansScreen({super.key});

  @override
  State<SubscriptionPlansScreen> createState() =>
      _SubscriptionPlansScreenState();
}

class _SubscriptionPlansScreenState extends State<SubscriptionPlansScreen> {
  bool _isYearly = false;

  // بيانات الخطط لتسهيل التعديل
  final Map<String, dynamic> standardPlan = {
    'title': 'Standard',
    'desc': 'Essential support for your daily practice.',
    'monthlyPrice': '150',
    'yearlyPrice': '600', // كما في الصورة
    'features': [
      {
        'text': '2 Clinical Sessions',
        'sub': '',
        'enabled': true,
        'yearlyText': '12 Clinical Sessions',
      },
      {'text': 'Standard Booking Access', 'sub': '', 'enabled': true},
      {'text': 'No Crisis Chat Access', 'sub': '', 'enabled': false},
    ],
  };

  final Map<String, dynamic> carePlan = {
    'title': 'TBTABA Care',
    'desc': 'Comprehensive clinical sanctuary for specialists.',
    'monthlyPrice': '200',
    'yearlyPrice': '1160', // كما في الصورة
    'features': [
      {
        'text': '4 Sessions',
        'sub': 'Double the capacity',
        'enabled': true,
        'yearlyText': '26Sessions',
      },
      {
        'text': 'Priority Booking',
        'sub': 'Always get your preferred slot',
        'enabled': true,
      },
      {
        'text': 'Crisis Chat',
        'sub': '24/7 immediate clinical response',
        'enabled': true,
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // أو AppColors.white حسب الخلفية
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          // gradient: AppColors.verticalBackgroundGradient, // يمكنك إعادتها إذا أردت
          color: Color(0xFFF8FAFC), // لون خلفية فاتح جداً مثل الصور
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center, // توسيط العناوين
              children: [
                const Text(
                  'Choose Your Path to Wellness',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Select the plan that best fits your clinical needs and personal growth journey.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 32),

                // 1. Billing Toggle
                _buildBillingToggle(),

                const SizedBox(height: 16),

                // 2. Save Badge (يظهر فقط في Yearly)
                _buildSaveBadge(),
                const SizedBox(height: 24),

                // 3. Standard Plan Card
                _buildPlanCard(
                  planData: standardPlan,
                  isRecommended: false,
                  price: _isYearly
                      ? standardPlan['yearlyPrice']
                      : standardPlan['monthlyPrice'],
                  btnText: 'Get Started',
                  btnStyle: _ButtonStyle.outlined,
                  onTap: () => _goToCheckout(
                    // <--- أضف هذا الجزء
                    _isYearly ? 'Standard Yearly' : 'Standard Monthly',
                    _isYearly ? 600.0 : 150.0,
                  ),
                ),

                const SizedBox(height: 20),

                // 4. TBTABA Care Card
                _buildPlanCard(
                  planData: carePlan,
                  isRecommended: true,
                  price: _isYearly
                      ? carePlan['yearlyPrice']
                      : carePlan['monthlyPrice'],
                  btnText: _isYearly
                      ? 'Upgrade to Yearly Care'
                      : 'Upgrade to Care',
                  btnStyle: _ButtonStyle.filledGreen,
                  onTap: () => _goToCheckout(
                    // <--- أضف هذا الجزء
                    _isYearly ? 'TBTABA Care Yearly' : 'TBTABA Care Monthly',
                    _isYearly ? 1160.0 : 200.0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Widgets ---

  Widget _buildBillingToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0), // رمادي فاتح للخلفية
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildToggleOption('Monthly', !_isYearly),
          _buildToggleOption('Yearly', _isYearly),
        ],
      ),
    );
  }

  Widget _buildToggleOption(String label, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _isYearly = (label == 'Yearly')),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? Colors.black : Colors.grey[600],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSaveBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF22C55E), // أخضر زي الصورة
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            _isYearly ? 'SAVE 20% ON YEARLY PLANS' : 'SAVE 20%',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required Map<String, dynamic> planData,
    required bool isRecommended,
    required String price,
    required String btnText,
    required _ButtonStyle btnStyle,
    required VoidCallback onTap, // <--- أضف هذا السطر
  }) {
    Color borderColor = isRecommended
        ? const Color(0xFF064E3B)
        : Colors.transparent; // أخضر غامق للـ Recommended
    Color cardShadowColor = isRecommended
        ? const Color(0xFF064E3B).withValues(alpha: 0.1)
        : Colors.black.withValues(alpha: 0.05);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: isRecommended ? 2 : 1),
        boxShadow: [
          BoxShadow(
            color: cardShadowColor,
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      planData['title'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      planData['desc'],
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              if (isRecommended)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: const BoxDecoration(
                    color: Color(0xFF064E3B), // أخضر غامق جداً
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                      topRight: Radius.circular(8), // أو حسب التصميم
                    ),
                  ),
                  // ملاحظة: الـ Badge في الصورة يبدو كأنه خارج الكارد قليلاً أو ملتصق بالحافة
                  // هنا وضعته داخل الكارد في الزاوية
                  child: const Text(
                    'RECOMMENDED',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 24),

          // Price Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  height: 1,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'EGP/mo',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Features List
          ..._buildFeaturesList(planData['features']),

          const SizedBox(height: 24),

          // Action Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: btnStyle == _ButtonStyle.filledGreen
                    ? const Color(0xFF166534) // أخضر غامق للزر
                    : Colors.white,
                foregroundColor: btnStyle == _ButtonStyle.filledGreen
                    ? Colors.white
                    : const Color(0xFF0050CB), // أزرق للنص في الزر الشفاف
                side: btnStyle == _ButtonStyle.outlined
                    ? const BorderSide(color: Color(0xFF0050CB), width: 1.5)
                    : null,
                elevation: btnStyle == _ButtonStyle.filledGreen ? 4 : 0,
                shadowColor: const Color(0xFF166534).withValues(alpha: 0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                btnText,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFeaturesList(List<dynamic> features) {
    return features.map((feature) {
      bool isEnabled = feature['enabled'];
      String text = _isYearly && feature['yearlyText'] != null
          ? feature['yearlyText']
          : feature['text'];
      String? subText = feature['sub'];

      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isEnabled ? Icons.check_circle_outlined : Icons.cancel_outlined,
              size: 20,
              color: isEnabled
                  ? const Color(0xFF0050CB)
                  : Color(0xFFC2C6D8), // أزرق للـ Check
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isEnabled ? Colors.black : Colors.grey[500],
                    ),
                  ),
                  if (subText != null && subText.isNotEmpty)
                    Text(
                      subText,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                        height: 1.2,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  void _goToCheckout(String plan, double price) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutScreen(planName: plan, price: price),
      ),
    );
  }
}

enum _ButtonStyle { outlined, filledGreen }
