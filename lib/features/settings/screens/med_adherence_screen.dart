import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class MedAdherenceScreen extends StatelessWidget {
  const MedAdherenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.analytics_rounded, size: 64, color: AppColors.primary),
            const SizedBox(height: 16),
            const Text(
              'AI Adherence Insights',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Track your medication adherence and get insights.',
              style: TextStyle(fontSize: 14, color: AppColors.sub),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Reminders'),
            ),
          ],
        ),
      ),
    );
  }
}
