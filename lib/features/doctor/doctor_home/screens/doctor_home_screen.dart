import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_wallet_app/app_theme.dart';

class DoctorHomeScreen extends StatefulWidget {
  const DoctorHomeScreen({super.key});

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen> {
  int _selectedTab = 0;
  final _tabs = const ['Today', 'Patients', 'Earnings', 'Prescriptions'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dashboard',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Welcome, Dr. Mensah',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.sub,
                    ),
                  ),
                ],
              ),
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: AppColors.primaryDark,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  'AM',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Stats Row
          Row(
            children: const [
              _StatCard(
                value: '147',
                label: 'Patients',
                bgColor: Color(0xFFE8F0FE),
                textColor: Color(0xFF2563EB),
              ),
              SizedBox(width: 10),
              _StatCard(
                value: '12',
                label: 'Today',
                bgColor: Color(0xFFE8F5EF),
                textColor: Color(0xFF0D6E4F),
              ),
              SizedBox(width: 10),
              _StatCard(
                value: 'GH₵\n294',
                label: 'Earned',
                bgColor: Color(0xFFFEF3C7),
                textColor: Color(0xFFD97706),
              ),
              SizedBox(width: 10),
              _StatCard(
                value: '4.8',
                label: 'Rating',
                bgColor: Color(0xFFFDE8EA),
                textColor: Color(0xFFE63946),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Vitals Alerts
          Row(
            children: [
              const Text('🚨', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(
                'Vitals Alerts',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.danger,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const _VitalAlertCard(
            name: 'Ama Serwaa',
            detail: 'BP 180/110 · 5 min ago',
            severity: 'CRITICAL',
            borderColor: AppColors.danger,
            badgeColor: AppColors.danger,
          ),
          const SizedBox(height: 8),
          const _VitalAlertCard(
            name: 'Yaw Asante',
            detail: 'Glucose 285 mg/dL · 20 min ago',
            severity: 'HIGH',
            borderColor: Color(0xFFF59E0B),
            badgeColor: Color(0xFFF59E0B),
          ),
          const SizedBox(height: 20),
          // Tab row
          Row(
            children: List.generate(_tabs.length, (i) {
              final selected = _selectedTab == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTab = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _tabs[i],
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? AppColors.text : AppColors.sub,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          // Tab content
          if (_selectedTab == 0) _buildTodayTab(),
          if (_selectedTab == 1) _buildPatientsTab(),
          if (_selectedTab == 2) _buildEarningsTab(),
          if (_selectedTab == 3) _buildPrescriptionsTab(),
        ],
      ),
    );
  }

  // ── Today Tab ───────────────────────────────────────────────────────
  Widget _buildTodayTab() {
    return Column(
      children: [
        const _AppointmentCard(
          initials: 'AS',
          avatarColor: Color(0xFFFFCDD2),
          initialsColor: Color(0xFFE53935),
          name: 'Ama Serwaa',
          detail: 'Diabetes Check · 10:00 AM',
          status: 'Pending',
          statusColor: Color(0xFFF59E0B),
        ),
        const SizedBox(height: 10),
        const _AppointmentCard(
          initials: 'KM',
          avatarColor: Color(0xFFC8E6C9),
          initialsColor: Color(0xFF2E7D32),
          name: 'Kweku Mensah',
          detail: 'Follow-up · 10:30 AM',
          status: 'Done',
          statusColor: Color(0xFF0D6E4F),
        ),
        const SizedBox(height: 10),
        const _AppointmentCard(
          initials: 'EB',
          avatarColor: Color(0xFFBBDEFB),
          initialsColor: Color(0xFF1565C0),
          name: 'Esi Boateng',
          detail: 'New Patient · 11:00 AM',
          status: 'Pending',
          statusColor: Color(0xFFF59E0B),
        ),
        const SizedBox(height: 10),
        const _AppointmentCard(
          initials: 'YA',
          avatarColor: Color(0xFFFFE0B2),
          initialsColor: Color(0xFFE65100),
          name: 'Yaw Asante',
          detail: 'Blood Pressure · 11:30 AM',
          status: 'Upcoming',
          statusColor: Color(0xFF2563EB),
        ),
        const SizedBox(height: 20),
        // Update Patient Record button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 20),
            label: Text(
              'Update Patient Record (Earn GH₵ 2)',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Patients Tab ────────────────────────────────────────────────────
  Widget _buildPatientsTab() {
    const patients = [
      ('AS', Color(0xFFFFCDD2), Color(0xFFE53935), 'Ama Serwaa',
          'Diabetes Check · 10:00 AM'),
      ('KM', Color(0xFFC8E6C9), Color(0xFF2E7D32), 'Kweku Mensah',
          'Follow-up · 10:30 AM'),
      ('EB', Color(0xFFBBDEFB), Color(0xFF1565C0), 'Esi Boateng',
          'New Patient · 11:00 AM'),
      ('YA', Color(0xFFFFE0B2), Color(0xFFE65100), 'Yaw Asante',
          'Blood Pressure · 11:30 AM'),
      ('AP', Color(0xFFFFCDD2), Color(0xFFE53935), 'Adwoa Poku',
          'Asthma · Last: 8 Feb'),
      ('KD', Color(0xFFC8E6C9), Color(0xFF2E7D32), 'Kofi Darkwa',
          'Malaria · Last: 5 Feb'),
    ];

    return Column(
      children: [
        // Search bar
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: TextField(
            style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
            decoration: InputDecoration(
              hintText: 'Search patients...',
              hintStyle: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.sub,
              ),
              prefixIcon:
                  const Icon(Icons.search_rounded, color: AppColors.sub),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Patient list
        ...patients.map(
          (p) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: p.$2,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      p.$1,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: p.$3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.$4,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          p.$5,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.sub,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Update',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Earnings Tab ────────────────────────────────────────────────────
  Widget _buildEarningsTab() {
    return Column(
      children: [
        // Total earnings card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF3C7),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Earnings This Month',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFFD97706),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'GH₵ 294.00',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF92400E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '147 patients · 89 updates',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFD97706),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // Breakdown rows
        _buildEarningsRow('Enrollments (147 × GH₵ 2)', 'GH₵ 294'),
        const SizedBox(height: 10),
        _buildEarningsRow('Updates (89 × GH₵ 1)', 'GH₵ 89'),
        const SizedBox(height: 10),
        _buildEarningsRow('Milestone bonus', 'GH₵ 50'),
        const SizedBox(height: 24),
        // Withdraw button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEA580C),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'Withdraw to MoMo',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEarningsRow(String label, String amount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.sub,
            ),
          ),
          Text(
            amount,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF92400E),
            ),
          ),
        ],
      ),
    );
  }

  // ── Prescriptions Tab ───────────────────────────────────────────────
  Widget _buildPrescriptionsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Write and manage prescriptions',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.sub,
          ),
        ),
        const SizedBox(height: 16),
        // Patient dropdown
        Text(
          'Patient',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Ama Serwaa',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppColors.sub),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Medication
        _buildPrescriptionField('Medication', 'e.g. Metformin 500mg'),
        const SizedBox(height: 20),
        // Dosage & Duration row
        Row(
          children: [
            Expanded(
              child:
                  _buildPrescriptionField('Dosage', 'e.g. 2x daily'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child:
                  _buildPrescriptionField('Duration', 'e.g. 30 days'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Qty
        _buildPrescriptionField('Qty', 'e.g. 60 tablets'),
        const SizedBox(height: 20),
        // Notes
        Text(
          'Notes',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.sub,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            maxLines: 4,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
            decoration: InputDecoration(
              hintText: 'Additional instructions...',
              hintStyle: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.sub,
              ),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Send button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'Send to Patient & Pharmacy',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Recent Prescriptions
        Text(
          'Recent Prescriptions',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 12),
        _buildRecentPrescription(
          'Ama Serwaa',
          'Metformin 500mg · 14 Feb',
          'Sent',
          const Color(0xFF2563EB),
        ),
        const SizedBox(height: 10),
        _buildRecentPrescription(
          'Kweku Mensah',
          'Atorvastatin 20mg · 10 Feb',
          'Done',
          const Color(0xFF0D6E4F),
        ),
      ],
    );
  }

  Widget _buildPrescriptionField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.sub,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.text,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.sub,
              ),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentPrescription(
      String name, String detail, String status, Color statusColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.sub,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Stat Card ──────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color bgColor;
  final Color textColor;

  const _StatCard({
    required this.value,
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              value,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: textColor,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: textColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Vital Alert Card ──────────────────────────────────────────────────

class _VitalAlertCard extends StatelessWidget {
  final String name;
  final String detail;
  final String severity;
  final Color borderColor;
  final Color badgeColor;

  const _VitalAlertCard({
    required this.name,
    required this.detail,
    required this.severity,
    required this.borderColor,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: borderColor, width: 3),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: borderColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.sub,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              severity,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Appointment Card ──────────────────────────────────────────────────

class _AppointmentCard extends StatelessWidget {
  final String initials;
  final Color avatarColor;
  final Color initialsColor;
  final String name;
  final String detail;
  final String status;
  final Color statusColor;

  const _AppointmentCard({
    required this.initials,
    required this.avatarColor,
    required this.initialsColor,
    required this.name,
    required this.detail,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: avatarColor,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: initialsColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.sub,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
