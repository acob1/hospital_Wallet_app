import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/features/patient/emergency/screens/emergency_screen.dart';
import 'package:health_wallet_app/features/patient/emergency/screens/emergency_settings_screen.dart';
import 'package:health_wallet_app/features/profile/screens/medical_history_screen.dart';
import 'package:health_wallet_app/features/profile/screens/view_appointments_screen.dart';
import 'package:health_wallet_app/features/patient/insurance/screens/insurance_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;

  static const _tabs = [
    'Overview',
    'History',
    'Labs',
    'Files',
    'Appts',
    'Insurance',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        children: [
          const _ProfileHeader(),
          const SizedBox(height: 16),
          _TabBar(
            tabs: _tabs,
            selectedIndex: _selectedTab,
            onTap: (i) {
              setState(() => _selectedTab = i);
            },
          ),
          const SizedBox(height: 16),
          _buildTabContent(),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return const _OverviewTab();
      case 1:
        return const _HistoryTab();
      case 2:
        return const _LabsTab();
      case 3:
        return const _FilesTab();
      case 4:
        return const _ApptsTab();
      case 5:
        return const _InsuranceTab();
      default:
        return const _OverviewTab();
    }
  }
}

// ─── Profile Header ─────────────────────────────────────────────────────────

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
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
            child: const Text(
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
            'ID: ${profileData['id']} \u00b7 15 Mar 1984 \u00b7 Male',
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
                icon: '\ud83d\udee1\ufe0f',
                label: 'Emergency ID',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      backgroundColor: AppColors.bg,
                      appBar: AppBar(
                        leading: IconButton(
                          icon: const Icon(Icons.arrow_back_rounded),
                          onPressed: () => Navigator.pop(context),
                        ),
                        title: const Text('Emergency ID'),
                      ),
                      body: const EmergencyScreen(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _HeaderButton(
                icon: '\u2699\ufe0f',
                label: 'ID Settings',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EmergencySettingsScreen(),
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

// ─── Tab Bar ────────────────────────────────────────────────────────────────

class _TabBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _TabBar({
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 4),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onTap(index),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.card : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                tabs[index],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? AppColors.text : AppColors.sub,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── Shared Widgets ─────────────────────────────────────────────────────────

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
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
      ),
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: AppColors.card,
  borderRadius: BorderRadius.circular(16),
  boxShadow: [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.04),
      blurRadius: 3,
      offset: const Offset(0, 1),
    ),
  ],
);

Widget _primaryButton(String label) => Container(
  width: double.infinity,
  padding: const EdgeInsets.symmetric(vertical: 16),
  decoration: BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(16),
  ),
  alignment: Alignment.center,
  child: Text(
    label,
    style: const TextStyle(
      color: Colors.white,
      fontSize: 15,
      fontWeight: FontWeight.w700,
    ),
  ),
);

// ─── Tab 0: Overview ────────────────────────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  const _OverviewTab();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _OverviewGrid(profileData: profileData),
        const SizedBox(height: 24),
        const _SectionTitle('Conditions'),
        const _ConditionChip('Type 2 Diabetes', '2019'),
        const _ConditionChip('Hypertension', '2021'),
        const SizedBox(height: 24),
        const _SectionTitle('Allergies'),
        const _AllergyChip('Penicillin', 'Severe'),
        const _AllergyChip('Shellfish', 'Moderate'),
        const _AllergyChip('Latex', 'Mild'),
        const SizedBox(height: 24),
        const _SectionTitle('Current Medications'),
        const _MedicationTile(
          'Metformin 500mg',
          '2\u00d7 daily \u00b7 Refill: 15 Feb 2026',
        ),
        const SizedBox(height: 10),
        const _MedicationTile(
          'Amlodipine 5mg',
          '1\u00d7 daily \u00b7 Refill: 28 Feb 2026',
        ),
        const SizedBox(height: 24),
        const _SectionTitle('Insurance'),
        const _OverviewInsuranceCard(),
        const SizedBox(height: 10),
        const _OverviewInsuranceCard(
          emoji: '\ud83c\udf3f',
          title: 'Acacia Health \u2013 Gold Plan',
          subtitle: 'Private Insurance',
          rating: '4.8',
          badge: 'Private',
          badgeColor: AppColors.blue,
          badgeBg: AppColors.blueLight,
          iconBg: AppColors.blueLight,
          plans: '3 plans',
          price: 'From GH\u20b5 280/mo',
        ),
        const SizedBox(height: 24),
        const _SectionTitle('Emergency Contacts'),
        const _EmergencyContactsCard(),
        const SizedBox(height: 24),
        const _SectionTitle('Personal Information'),
        const _PersonalInfoCard(),
      ],
    );
  }
}

class _OverviewGrid extends StatelessWidget {
  final Map<String, String> profileData;
  const _OverviewGrid({required this.profileData});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        '\ud83e\ude78',
        'BLOOD TYPE',
        profileData['bloodType']!,
        AppColors.dangerLight,
      ),
      ('\ud83d\udccf', 'HEIGHT', profileData['height']!, AppColors.goldLight),
      ('\u2696\ufe0f', 'WEIGHT', profileData['weight']!, AppColors.blueLight),
      (
        '\ud83e\uddec',
        'GENOTYPE',
        profileData['genotype']!,
        AppColors.purpleLight,
      ),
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
              decoration: _cardDecoration(),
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
      child: Container(
        decoration: _cardDecoration(),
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
    );
  }
}

class _AllergyChip extends StatelessWidget {
  final String name;
  final String severity;
  const _AllergyChip(this.name, this.severity);

  (Color, Color) _colors() => switch (severity) {
    'Severe' => (AppColors.dangerLight, AppColors.danger),
    'Moderate' => (AppColors.accentLight, AppColors.accent),
    'Mild' => (AppColors.goldLight, AppColors.gold),
    _ => (AppColors.accentLight, AppColors.accent),
  };

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _colors();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: _cardDecoration(),
        padding: const EdgeInsets.all(14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '\u26a0\ufe0f $name',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                severity,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ),
          ],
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
    return Container(
      decoration: _cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: const TextStyle(fontSize: 12, color: AppColors.sub),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.sub,
            size: 22,
          ),
        ],
      ),
    );
  }
}

class _EmergencyContactsCard extends StatelessWidget {
  const _EmergencyContactsCard();

  @override
  Widget build(BuildContext context) {
    const contacts = [
      ('Ama Agyeman', 'Wife', '+233 24 123 4567'),
      ('Dr. Mensah', 'Physician', '+233 20 987 6543'),
      ('Kwaku Agyeman', 'Brother', '+233 55 987 1234'),
    ];
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          for (int i = 0; i < contacts.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: AppColors.border,
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.greenLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.phone_rounded,
                      size: 20,
                      color: AppColors.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contacts[i].$1,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          '${contacts[i].$2} \u00b7 ${contacts[i].$3}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.sub,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.sub,
                    size: 22,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PersonalInfoCard extends StatelessWidget {
  const _PersonalInfoCard();

  @override
  Widget build(BuildContext context) {
    const items = [
      ('Phone', '+233 24 123 4567'),
      ('Email', 'kofi.agyeman@gmail.com'),
      ('NHIS Number', 'NHIS-GH-2894751'),
      ('Date of Birth', '15 Mar 1984'),
    ];
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: AppColors.border,
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      items[i].$1,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.sub,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[i].$2,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OverviewInsuranceCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final String rating;
  final String badge;
  final Color badgeColor;
  final Color badgeBg;
  final Color iconBg;
  final String plans;
  final String price;

  const _OverviewInsuranceCard({
    this.emoji = '\ud83c\uddec\ud83c\udded',
    this.title = 'NHIS \u2013 National Health Insurance',
    this.subtitle = 'Government Scheme',
    this.rating = '4.5',
    this.badge = 'Public',
    this.badgeColor = AppColors.green,
    this.badgeBg = AppColors.greenLight,
    this.iconBg = AppColors.greenLight,
    this.plans = '1 plan',
    this.price = 'From GH\u20b5 30/yr',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(emoji, style: const TextStyle(fontSize: 26)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.sub,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: AppColors.gold,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          rating,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            badge,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: badgeColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                plans,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.sub,
                ),
              ),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Tab 1: History ─────────────────────────────────────────────────────────

class _HistoryTab extends StatelessWidget {
  const _HistoryTab();

  @override
  Widget build(BuildContext context) {
    const entries = [
      (
        'Visit',
        'Dr. Ama Mensah',
        '10 Feb 2026',
        'Routine diabetes check. HbA1c slightly elevated at 7.2%. Recommended dietary adjustment.',
        'Routine',
        AppColors.green,
      ),
      (
        'Cardiology',
        'Dr. Kwame Asante',
        '15 Jan 2026',
        'BP stable at 138/88. Continue current medication. Follow-up in 3 months.',
        'Routine',
        AppColors.blue,
      ),
      (
        'Visit',
        'Dr. Ama Mensah',
        '3 Jan 2026',
        'Reported dizziness and lightheadedness. Chest X-ray ordered and results were normal. Likely related to medication adjustment.',
        'Routine',
        AppColors.green,
      ),
    ];
    return Column(
      children: [
        for (final e in entries) ...[
          _HistoryCard(
            title: e.$1,
            doctor: e.$2,
            date: e.$3,
            desc: e.$4,
            badge: e.$5,
            accentColor: e.$6,
          ),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MedicalHistoryScreen()),
          ),
          child: _primaryButton('View Full Medical History'),
        ),
      ],
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final String title;
  final String doctor;
  final String date;
  final String desc;
  final String badge;
  final Color accentColor;

  const _HistoryCard({
    required this.title,
    required this.doctor,
    required this.date,
    required this.desc,
    required this.badge,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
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
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.text,
                              ),
                            ),
                            Text(
                              '$doctor \u00b7 $date',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.sub,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.greenLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      desc,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.sub,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Tab 2: Labs ────────────────────────────────────────────────────────────

class _LabsTab extends StatelessWidget {
  const _LabsTab();

  @override
  Widget build(BuildContext context) {
    const results = [
      (
        'Fasting Blood Sugar',
        'Dr. Mensah',
        '10 Feb 2026',
        '142 mg/dL',
        'High',
        true,
      ),
      ('HbA1c', 'Dr. Mensah', '10 Feb 2026', '7.2%', 'High', true),
      (
        'Complete Blood Count',
        'Dr. Asante',
        '15 Jan 2026',
        'Normal',
        'Normal',
        false,
      ),
      ('Lipid Panel', 'Dr. Asante', '15 Jan 2026', 'LDL 142', 'High', true),
      (
        'Kidney Function (eGFR)',
        'Dr. Mensah',
        '10 Dec 2025',
        '88 mL/min',
        'Normal',
        false,
      ),
    ];
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Text(
            '\ud83e\udde0 AI Lab Interpreter \u2014 Explain in Plain Language',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 14),
        for (final r in results) ...[
          _LabResultCard(
            name: r.$1,
            doctor: r.$2,
            date: r.$3,
            value: r.$4,
            status: r.$5,
            isHigh: r.$6,
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _LabResultCard extends StatelessWidget {
  final String name;
  final String doctor;
  final String date;
  final String value;
  final String status;
  final bool isHigh;

  const _LabResultCard({
    required this.name,
    required this.doctor,
    required this.date,
    required this.value,
    required this.status,
    required this.isHigh,
  });

  @override
  Widget build(BuildContext context) {
    final valueColor = isHigh ? AppColors.danger : AppColors.green;
    final badgeBg = isHigh ? AppColors.dangerLight : AppColors.greenLight;
    return Container(
      decoration: _cardDecoration(),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$doctor \u00b7 $date',
                  style: const TextStyle(fontSize: 12, color: AppColors.sub),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                ),
              ),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: valueColor,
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

// ─── Tab 3: Files ───────────────────────────────────────────────────────────

class _FilesTab extends StatelessWidget {
  const _FilesTab();

  @override
  Widget build(BuildContext context) {
    const files = [
      (
        '\ud83e\ude7b',
        AppColors.blueLight,
        'Chest X-Ray Report',
        '3 Jan 2026',
        'Imaging',
      ),
      (
        '\ud83d\udc97',
        AppColors.dangerLight,
        'ECG Report',
        '15 Jan 2026',
        'Cardiology',
      ),
      (
        '\ud83d\udcca',
        AppColors.blueLight,
        'Blood Sugar Log (Dec)',
        '31 Dec 2025',
        'Lab',
      ),
      (
        '\ud83d\udc8a',
        AppColors.accentLight,
        'Prescription \u2013 Metformin',
        '10 Feb 2026',
        'Prescription',
      ),
      (
        '\ud83d\udcb3',
        AppColors.lightGrey,
        'Insurance Card (NHIS)',
        '1 Jan 2026',
        'Insurance',
      ),
    ];
    return Column(
      children: [
        for (final f in files) ...[
          _FileCard(
            emoji: f.$1,
            iconBg: f.$2,
            title: f.$3,
            date: f.$4,
            category: f.$5,
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 10),
        _primaryButton('\u002b  Upload Document'),
      ],
    );
  }
}

class _FileCard extends StatelessWidget {
  final String emoji;
  final Color iconBg;
  final String title;
  final String date;
  final String category;

  const _FileCard({
    required this.emoji,
    required this.iconBg,
    required this.title,
    required this.date,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration(),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$date \u00b7 $category',
                  style: const TextStyle(fontSize: 12, color: AppColors.sub),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.sub,
            size: 22,
          ),
        ],
      ),
    );
  }
}

// ─── Tab 4: Appts ───────────────────────────────────────────────────────────

class _ApptsTab extends StatelessWidget {
  const _ApptsTab();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your upcoming and past appointments',
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
        const SizedBox(height: 14),
        for (final a in mockAppointments) ...[
          _ApptCard(
            doctor: a.docName,
            spec: a.spec,
            type: a.type,
            date: a.date,
            time: a.time,
            isUpcoming: a.status == 'upcoming',
          ),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ViewAppointmentsScreen()),
          ),
          child: _primaryButton('View All Appointments'),
        ),
      ],
    );
  }
}

class _ApptCard extends StatelessWidget {
  final String doctor;
  final String spec;
  final String type;
  final String date;
  final String time;
  final bool isUpcoming;

  const _ApptCard({
    required this.doctor,
    required this.spec,
    required this.type,
    required this.date,
    required this.time,
    required this.isUpcoming,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = isUpcoming ? AppColors.green : AppColors.sub;
    final statusLabel = isUpcoming ? 'Upcoming' : 'Done';
    final statusBg = isUpcoming ? AppColors.greenLight : AppColors.lightGrey;
    final statusFg = isUpcoming ? AppColors.green : AppColors.sub;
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
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doctor,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '$spec \u00b7 $type',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.sub,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: statusBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            statusLabel,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: statusFg,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '\ud83d\udcc5 $date \u00b7 \ud83d\udd52 $time',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.sub,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Tab 5: Insurance ───────────────────────────────────────────────────────

class _InsuranceTab extends StatelessWidget {
  const _InsuranceTab();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your health insurance details',
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
        const SizedBox(height: 14),
        _InsuranceCard(
          emoji: '\ud83c\uddec\ud83c\udded',
          name: 'NHIS',
          subtitle: 'National Health Insurance Scheme',
          accentColor: AppColors.green,
          fields: const [
            ('Member ID', 'NHIS-GH-2894751'),
            ('Plan', 'NHIS Basic'),
            ('Expiry', '31 Dec 2026'),
            ('Dependents', '2'),
          ],
        ),
        const SizedBox(height: 14),
        _InsuranceCard(
          emoji: '\ud83c\udf3f',
          name: 'Acacia Health',
          subtitle: 'Private Insurance \u2014 Gold Plan',
          accentColor: AppColors.blue,
          fields: const [
            ('Policy No', 'AH-2026-04821'),
            ('Plan', 'Gold'),
            ('Premium', 'GH\u20b5 280/mo'),
            ('Limit', 'GH\u20b5 150,000/yr'),
          ],
          coverageTags: const [
            'Outpatient',
            'Inpatient',
            'Dental',
            'Optical',
            'Mental Health',
            'Maternity',
          ],
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Scaffold(
                backgroundColor: AppColors.bg,
                appBar: AppBar(
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                  title: const Text('Health Insurance'),
                ),
                body: const InsuranceScreen(),
              ),
            ),
          ),
          child: _primaryButton('Browse Insurance Plans'),
        ),
      ],
    );
  }
}

class _InsuranceCard extends StatelessWidget {
  final String emoji;
  final String name;
  final String subtitle;
  final Color accentColor;
  final List<(String, String)> fields;
  final List<String>? coverageTags;

  const _InsuranceCard({
    required this.emoji,
    required this.name,
    required this.subtitle,
    required this.accentColor,
    required this.fields,
    this.coverageTags,
  });

  @override
  Widget build(BuildContext context) {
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
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Text(emoji, style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.text,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.greenLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Active',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.sub,
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (int row = 0; row < fields.length; row += 2) ...[
                      if (row > 0) const SizedBox(height: 8),
                      Row(
                        children: [
                          for (
                            int col = 0;
                            col < 2 && row + col < fields.length;
                            col++
                          ) ...[
                            if (col > 0) const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.bg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      fields[row + col].$1,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.sub,
                                      ),
                                    ),
                                    Text(
                                      fields[row + col].$2,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                    if (coverageTags != null) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: coverageTags!
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.greenLight,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '\u2713 $tag',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.green,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
