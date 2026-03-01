import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/features/patient/telehealth/screens/telehealth_screen.dart';
import 'package:health_wallet_app/features/patient/appointments/screens/appointments_screen.dart';

class FollowUpScreen extends StatelessWidget {
  const FollowUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheduled = mockFollowUps.where((f) => f.type == 'scheduled').toList();
    final recommended = mockFollowUps.where((f) => f.type == 'recommended').toList();
    final completed = mockFollowUps.where((f) => f.type == 'completed').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Follow up'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelehealthScreen())),
            icon: const Icon(Icons.add_rounded, size: 20),
            label: const Text('Add follow-up'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelehealthScreen())),
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.add_rounded, color: Colors.white),
              label: const Text('Schedule follow-up', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your follow-up visits and care reminders',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.sub,
                fontWeight: FontWeight.w500,
              ),
            ),
            ...[
              const SizedBox(height: 16),
              Material(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelehealthScreen())),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(Icons.add_rounded, color: Colors.white, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Add a follow-up', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                              Text('Book with a doctor for a follow-up visit', style: TextStyle(fontSize: 12, color: AppColors.sub)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: AppColors.sub, size: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            const _SectionTitle('Upcoming follow-ups'),
            const SizedBox(height: 10),
            if (scheduled.isEmpty)
              _EmptyCard(
                message: 'No follow-ups scheduled.',
                actionLabel: 'Book a follow-up',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelehealthScreen())),
              )
            else
              ...scheduled.map((f) => _FollowUpCard(followUp: f, onReschedule: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelehealthScreen())))),
            if (recommended.isNotEmpty) ...[
              const SizedBox(height: 20),
              const _SectionTitle('Recommended'),
              const SizedBox(height: 10),
              ...recommended.map((f) => _FollowUpCard(followUp: f, onReschedule: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TelehealthScreen())))),
            ],
            const SizedBox(height: 24),
            const _SectionTitle('Past follow-ups'),
            const SizedBox(height: 10),
            if (completed.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'No completed follow-ups yet.',
                  style: TextStyle(fontSize: 14, color: AppColors.sub),
                ),
              )
            else
              ...completed.map((f) => _FollowUpCard(followUp: f, isPast: true)),
            const SizedBox(height: 24),
            Material(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AppointmentsScreen())),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(Icons.calendar_today_rounded, color: AppColors.primary, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'View all appointments',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: AppColors.text,
                              ),
                            ),
                            Text(
                              'Upcoming and past appointments',
                              style: TextStyle(fontSize: 13, color: AppColors.sub),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded, color: AppColors.sub, size: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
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

class _FollowUpCard extends StatelessWidget {
  final FollowUp followUp;
  final bool isPast;
  final VoidCallback? onReschedule;

  const _FollowUpCard({required this.followUp, this.isPast = false, this.onReschedule});

  @override
  Widget build(BuildContext context) {
    final statusColor = followUp.type == 'scheduled'
        ? AppColors.green
        : followUp.type == 'recommended'
            ? AppColors.gold
            : AppColors.sub;
    final statusBg = followUp.type == 'scheduled'
        ? AppColors.greenLight
        : followUp.type == 'recommended'
            ? AppColors.goldLight
            : AppColors.bg;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          followUp.docName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          '${followUp.spec} · ${followUp.reason}',
                          style: const TextStyle(fontSize: 13, color: AppColors.sub),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '📅 ${followUp.date} · 🕐 ${followUp.time}',
                          style: const TextStyle(fontSize: 12, color: AppColors.sub, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      followUp.type == 'scheduled'
                          ? 'Scheduled'
                          : followUp.type == 'recommended'
                              ? 'Recommended'
                              : 'Done',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: statusColor),
                    ),
                  ),
                ],
              ),
              if (followUp.note != null && followUp.note!.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.note_rounded, size: 18, color: AppColors.gold),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          followUp.note!,
                          style: const TextStyle(fontSize: 13, color: AppColors.sub),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (!isPast && followUp.type == 'scheduled' && onReschedule != null) ...[
                const SizedBox(height: 14),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.danger,
                        side: const BorderSide(color: AppColors.dangerLight),
                      ),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: onReschedule,
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                      child: const Text('Re-schedule'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  final String message;
  final String actionLabel;
  final VoidCallback? onTap;

  const _EmptyCard({required this.message, required this.actionLabel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Icon(Icons.update_rounded, size: 48, color: AppColors.sub.withValues(alpha: 0.6)),
              const SizedBox(height: 12),
              Text(
                message,
                style: TextStyle(fontSize: 14, color: AppColors.sub),
                textAlign: TextAlign.center,
              ),
              if (onTap != null) ...[
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 20),
                    label: Text(actionLabel),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
