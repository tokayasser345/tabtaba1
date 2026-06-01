import 'package:flutter/material.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';

// SCREEN 4: Reset Password
// ═══════════════════════════════════════════════════════════════════════════
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.textDark),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text('Reset Password', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 8),
            const Text('Create a new, strong password that you don\'t use for other websites.', style: TextStyle(color: AppColors.textGrey)),
            const SizedBox(height: 32),
            const AppTextField(label: 'Password', hint: 'Enter password', icon: Icons.lock_outline, obscure: true),
            const SizedBox(height: 16),
            const AppTextField(label: 'Confirm Password', hint: 'Confirm your password', icon: Icons.lock_outline, obscure: true),
            const SizedBox(height: 40),
            GreenButton(
              label: 'Update Password',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PasswordChangedScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
