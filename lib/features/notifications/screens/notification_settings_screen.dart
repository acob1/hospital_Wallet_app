import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  // Medication Reminders
  bool _medicationReminders = true;
  bool _alarmSound = true;
  bool _buddyReminders = true;

  // Appointments
  bool _appointmentReminders = true;
  bool _twentyFourHourReminder = true;
  bool _oneHourReminder = true;

  // Health Updates
  bool _prescriptionReady = true;
  bool _labResults = true;

  // Insurance
  bool _insuranceExpiry = true;
  bool _claimUpdates = true;

  // Emergency
  bool _ambulanceAlerts = true;
  bool _emergencyAlerts = true;

  // Other
  bool _promotions = false;
  bool _medClips = true;
  bool _referralUpdates = true;

  // Quiet Hours
  bool _quietHours = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left_rounded, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Notifications & Alerts'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        foregroundColor: Colors.white,
      ),
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('Medication Reminders', [
              _ToggleItem(
                title: 'Medication Reminders',
                subtitle: "Get notified when it's time to take your medicine",
                value: _medicationReminders,
                onChanged: (v) =>
                    setState(() => _medicationReminders = v),
              ),
              _ToggleItem(
                title: 'Alarm Sound',
                subtitle: 'Play alarm sound for medication reminders',
                value: _alarmSound,
                onChanged: (v) => setState(() => _alarmSound = v),
              ),
              _ToggleItem(
                title: 'Buddy Reminders',
                subtitle: 'Notify your reminder buddy if you miss a dose',
                value: _buddyReminders,
                onChanged: (v) => setState(() => _buddyReminders = v),
                isLast: true,
              ),
            ]),
            _buildSection('Appointments', [
              _ToggleItem(
                title: 'Appointment Reminders',
                subtitle: 'Get reminded about upcoming appointments',
                value: _appointmentReminders,
                onChanged: (v) =>
                    setState(() => _appointmentReminders = v),
              ),
              _ToggleItem(
                title: '24-hour Reminder',
                subtitle: 'Notify 24 hours before appointment',
                value: _twentyFourHourReminder,
                onChanged: (v) =>
                    setState(() => _twentyFourHourReminder = v),
              ),
              _ToggleItem(
                title: '1-hour Reminder',
                subtitle: 'Notify 1 hour before appointment',
                value: _oneHourReminder,
                onChanged: (v) => setState(() => _oneHourReminder = v),
                isLast: true,
              ),
            ]),
            _buildSection('Health Updates', [
              _ToggleItem(
                title: 'Prescription Ready',
                subtitle: 'When pharmacy confirms your prescription',
                value: _prescriptionReady,
                onChanged: (v) =>
                    setState(() => _prescriptionReady = v),
              ),
              _ToggleItem(
                title: 'Lab Results',
                subtitle: 'When new lab results are uploaded',
                value: _labResults,
                onChanged: (v) => setState(() => _labResults = v),
                isLast: true,
              ),
            ]),
            _buildSection('Insurance', [
              _ToggleItem(
                title: 'Insurance Expiry',
                subtitle: 'Remind before insurance expires',
                value: _insuranceExpiry,
                onChanged: (v) =>
                    setState(() => _insuranceExpiry = v),
              ),
              _ToggleItem(
                title: 'Claim Updates',
                subtitle: 'Status updates on insurance claims',
                value: _claimUpdates,
                onChanged: (v) => setState(() => _claimUpdates = v),
                isLast: true,
              ),
            ]),
            _buildSection('Emergency', [
              _ToggleItem(
                title: 'Ambulance Alerts',
                subtitle: 'Dispatch and ETA updates',
                value: _ambulanceAlerts,
                onChanged: (v) =>
                    setState(() => _ambulanceAlerts = v),
              ),
              _ToggleItem(
                title: 'Emergency Alerts',
                subtitle: 'Health emergency broadcasts in your area',
                value: _emergencyAlerts,
                onChanged: (v) =>
                    setState(() => _emergencyAlerts = v),
                isLast: true,
              ),
            ]),
            _buildSection('Other', [
              _ToggleItem(
                title: 'Promotions & Offers',
                subtitle: 'Deals from pharmacies and stores',
                value: _promotions,
                onChanged: (v) => setState(() => _promotions = v),
              ),
              _ToggleItem(
                title: 'Med Clips',
                subtitle: 'New health education content',
                value: _medClips,
                onChanged: (v) => setState(() => _medClips = v),
              ),
              _ToggleItem(
                title: 'Referral Updates',
                subtitle: 'When your referrals sign up',
                value: _referralUpdates,
                onChanged: (v) =>
                    setState(() => _referralUpdates = v),
                isLast: true,
              ),
            ]),
            _buildSection('Quiet Hours', [
              _ToggleItem(
                title: 'Enable Quiet Hours',
                subtitle: 'Mute non-emergency notifications',
                value: _quietHours,
                onChanged: (v) => setState(() => _quietHours = v),
                isLast: true,
              ),
            ]),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Emergency alerts are always on and cannot be muted',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.sub,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<_ToggleItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: items,
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isLast;

  const _ToggleItem({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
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
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: value,
                onChanged: onChanged,
                activeThumbColor: Colors.white,
                activeTrackColor: AppColors.green,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: const Color(0xFFD1D5DB),
                trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
              ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(height: 1, indent: 16, endIndent: 16, color: AppColors.border),
      ],
    );
  }
}
