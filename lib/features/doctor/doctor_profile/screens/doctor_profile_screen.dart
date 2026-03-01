import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/doctor_attendance_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/doctor_bank_details_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/doctor_wallet_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/hospital_portal_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/pharmacy_portal_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_schedule/screens/doctor_schedule_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/doctor_edit_profile_screen.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        children: [
          _ProfileHeader(),
          const SizedBox(height: 20),
          // _OverviewSection(profileData: profileData),
          const SizedBox(height: 20),
          const _SectionTitle('GENERAL'),

          _ProfileMenu(),
          const SizedBox(height: 20),
          const _SectionTitle('ACCOUNT'),
          _AccountMenu(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.3),
                width: 3,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              'KA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            profileData['name']!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            'ID: ${profileData['id']} · Male',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _HeaderButton(
                icon: '✏️',
                label: 'Edit Profile',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DoctorEditProfileScreen(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _HeaderButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.15),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(icon, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}

class _ProfileMenu extends StatelessWidget {
  const _ProfileMenu();

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        '💰',
        'My Wallet',
        AppColors.primaryLight,
        AppColors.primary,
        const DoctorWalletScreen(),
      ),
      (
        '📅',
        'Add Bank Details',
        AppColors.greenLight,
        AppColors.green,
        const DoctorBankDetailsScreen(),
      ),
      (
        '🛡️',
        'My Attendances',
        AppColors.blueLight,
        AppColors.blue,
        const DoctorAttendanceScreen(),
      ),
      (
        '💊',
        'Hospital Schedule',
        AppColors.greenLight,
        AppColors.green,
        const Scaffold(
          backgroundColor: AppColors.bg,
          body: DoctorScheduleScreen(),
        ),
      ),
      (
        '🏪',
        'Hospital Portal',
        AppColors.purpleLight,
        AppColors.purple,
        const HospitalPortalScreen(),
      ),
      (
        '🏪',
        'Analytics Dashboard',
        AppColors.purpleLight,
        AppColors.purple,
        null,
      ),
      ('🏪', 'Lab Portal', AppColors.purpleLight, AppColors.purple, null),
      (
        '🏪',
        'Pharmacy Portal',
        AppColors.purpleLight,
        AppColors.purple,
        const PharmacyPortalScreen(),
      ),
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
            .map(
              (e) => ListTile(
                onTap: () {
                  if (e.$5 != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => e.$5!),
                    );
                  }
                },
                leading: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: e.$3,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    e.$1,
                    style: TextStyle(fontSize: 18, color: e.$4),
                  ),
                ),
                title: Text(
                  e.$2,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.sub,
                  size: 22,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _AccountMenu extends StatelessWidget {
  const _AccountMenu();

  @override
  Widget build(BuildContext context) {
    final items = [
      ('🔔', 'Push Notification', AppColors.primaryLight, AppColors.primary),
      ('🌍', 'Language', AppColors.greenLight, AppColors.green),
      ('⭐', 'Rate Us', AppColors.blueLight, AppColors.blue),
      ('📤', 'Share App', AppColors.goldLight, AppColors.gold),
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
            .map(
              (e) => ListTile(
                onTap: () {},
                leading: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: e.$3,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    e.$1,
                    style: TextStyle(fontSize: 18, color: e.$4),
                  ),
                ),
                title: Text(
                  e.$2,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.sub,
                  size: 22,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _OverviewSection extends StatelessWidget {
  final Map<String, String> profileData;

  const _OverviewSection({required this.profileData});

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
      childAspectRatio: 1.5,
      children: items
          .map(
            (e) => Container(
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
                  const SizedBox(height: 8),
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
            ),
          )
          .toList(),
    );
  }
}

class _ConditionChip extends StatelessWidget {
  final String name;
  final String since;

  const _ConditionChip(this.name, this.since);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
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
                    'Since $since',
                    style: const TextStyle(fontSize: 12, color: AppColors.sub),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.dangerLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Active',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.danger,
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

class _AllergyChip extends StatelessWidget {
  final String name;
  final String severity;

  const _AllergyChip(this.name, this.severity);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '⚠️ $name',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  severity,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.accent,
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

class _ContactTile extends StatelessWidget {
  final String name;
  final String relation;
  final String phone;

  const _ContactTile(this.name, this.relation, this.phone);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.greenLight,
            borderRadius: BorderRadius.circular(11),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.phone_rounded,
            size: 18,
            color: AppColors.green,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.text,
          ),
        ),
        subtitle: Text(
          '$relation · $phone',
          style: const TextStyle(fontSize: 12, color: AppColors.sub),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: AppColors.sub,
          size: 22,
        ),
      ),
    );
  }
}
