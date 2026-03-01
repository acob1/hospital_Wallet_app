import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/core/helpers/app_navigator.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Health Wallet',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Quick access to your medical essentials',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.sub,
            ),
          ),
          const SizedBox(height: 20),
          _VitalsGrid(),
          const SizedBox(height: 24),
          const _SectionTitle('Quick Links'),
          const SizedBox(height: 12),
          _WalletMenu(),
          const SizedBox(height: 24),
          const _SectionTitle('Conditions & Allergies'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _TagChip('Type 2 Diabetes', AppColors.dangerLight, AppColors.danger),
              _TagChip('Hypertension', AppColors.accentLight, AppColors.accent),
              _TagChip('Penicillin', AppColors.dangerLight, AppColors.danger),
              _TagChip('Shellfish', AppColors.accentLight, AppColors.accent),
            ],
          ),
          const SizedBox(height: 24),
          const _SectionTitle('Current Medications'),
          const SizedBox(height: 8),
          _MedicationTile('Metformin 500mg', '2x daily · Refill: 15 Feb 2026'),
          _MedicationTile('Amlodipine 5mg', '1x daily · Refill: 28 Feb 2026'),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.text,
      ),
    );
  }
}

class _VitalsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      ('🩸', 'Blood Type', profileData['bloodType']!, AppColors.dangerLight),
      ('📏', 'Height', profileData['height']!, AppColors.goldLight),
      ('⚖️', 'Weight', profileData['weight']!, AppColors.blueLight),
      ('🧬', 'Genotype', profileData['genotype']!, AppColors.purpleLight),
    ];
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.4,
      children: items
          .map((e) => Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: e.$4,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(e.$1, style: const TextStyle(fontSize: 18)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      e.$2,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.sub,
                      ),
                    ),
                    Text(
                      e.$3,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _WalletMenu extends StatelessWidget {
  const _WalletMenu();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('👤', 'Full Profile', 'profile', AppColors.primaryLight, AppColors.primary),
      ('🚨', 'Emergency ID', 'emergency', AppColors.dangerLight, AppColors.danger),
      ('⚙️', 'ID Display Settings', 'emergency-settings', AppColors.goldLight, AppColors.gold),
      ('💊', 'My Prescriptions', 'prescriptions', AppColors.greenLight, AppColors.green),
      ('📋', 'Health Records', 'health-records', AppColors.purpleLight, AppColors.purple),
      ('❤️', 'Vitals Tracker', 'vitals', AppColors.dangerLight, AppColors.danger),
      ('⏰', 'Medication Reminders', 'reminders', AppColors.blueLight, AppColors.blue),
      ('🏥', 'Insurance Claims', 'insurance-claims', AppColors.goldLight, AppColors.gold),
      ('🚑', 'Ambulance', 'ambulance', AppColors.dangerLight, AppColors.danger),
      ('🎁', 'Refer & Earn', 'referral', AppColors.greenLight, AppColors.green),
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: items
            .map((e) => ListTile(
                  onTap: () => AppNavigator.navigateByKey(context, e.$3),
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: e.$4,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    alignment: Alignment.center,
                    child: Text(e.$1, style: TextStyle(fontSize: 18, color: e.$5)),
                  ),
                  title: Text(
                    e.$2,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.sub, size: 22),
                ))
            .toList(),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _TagChip(this.label, this.bg, this.fg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}

class _MedicationTile extends StatelessWidget {
  final String name;
  final String detail;

  const _MedicationTile(this.name, this.detail);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    Text(
                      detail,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.sub,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.sub, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
