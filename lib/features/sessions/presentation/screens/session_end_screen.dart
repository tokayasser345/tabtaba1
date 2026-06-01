import 'package:flutter/material.dart';
import 'package:tabtaba/core/theme/app_colors.dart';
import 'package:tabtaba/core/widgets/shared_widgets.dart';
import 'package:tabtaba/features/shared/presentation/navigation/main_tab_shells.dart';

// SCREEN 12: Session End Screen
// ═══════════════════════════════════════════════════════════════════════════
class SessionEndScreen extends StatelessWidget {
  final String sessionNotes;
  const SessionEndScreen({super.key, this.sessionNotes = ''});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                child: const Icon(Icons.check_circle_outline, color: AppColors.primary, size: 60),
              ),
              const SizedBox(height: 24),
              const Text('Session Ended', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark)),
              const SizedBox(height: 8),
              const Text('Great session with Sarah Ahmed!\nSession duration: 45 minutes', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textGrey)),
              const SizedBox(height: 32),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.lightBg, borderRadius: BorderRadius.circular(20)),
                child: const Column(
                  children: [
                    _SummaryRow(label: 'Patient', value: 'Sarah Ahmed'),
                    Divider(),
                    _SummaryRow(label: 'Session Type', value: 'Video Call'),
                    Divider(),
                    _SummaryRow(label: 'Duration', value: '45 mins'),
                    Divider(),
                    _SummaryRow(label: 'Earnings', value: '200 EGP'),
                  ],
                ),
              ),
              const Spacer(),
              GreenButton(
                label: 'Back to Dashboard',
                onTap: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute<void>(builder: (_) => const TherapistTabsShell()), (route) => false),
              ),
              const SizedBox(height: 12),
              GreenButton(
                label: 'View Session Notes',
                onTap: () {
                  if (sessionNotes.trim().isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Session Notes', style: TextStyle(color: AppColors.primary)),
                        content: SingleChildScrollView(child: Text(sessionNotes)),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close', style: TextStyle(color: AppColors.primary)),
                          )
                        ],
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('No notes recorded for this session.'), duration: Duration(seconds: 2)),
                    );
                  }
                },
                outlined: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textGrey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
