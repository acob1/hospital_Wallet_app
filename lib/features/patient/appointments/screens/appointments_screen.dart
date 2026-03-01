import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/features/patient/appointments/screens/follow_up_screen.dart';


class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FollowUpScreen())),
            icon: const Icon(Icons.update_rounded, size: 20),
            label: const Text('Follow up'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _TabChip(label: 'Upcoming', active: true),
                const SizedBox(width: 8),
                _TabChip(label: 'Completed', active: false),
              ],
            ),
            const SizedBox(height: 20),
            ...mockAppointments.map((a) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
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
                                    Text(a.docName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                                    Text('${a.spec} · ${a.type}', style: const TextStyle(fontSize: 13, color: AppColors.sub)),
                                    const SizedBox(height: 4),
                                    Text('📅 ${a.date} · 🕐 ${a.time}', style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: a.status == 'upcoming' ? AppColors.greenLight : AppColors.bg,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  a.status == 'upcoming' ? 'Upcoming' : 'Done',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: a.status == 'upcoming' ? AppColors.green : AppColors.sub),
                                ),
                              ),
                            ],
                          ),
                          if (a.status == 'upcoming') ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {},
                                    style: OutlinedButton.styleFrom(foregroundColor: AppColors.danger, side: const BorderSide(color: AppColors.dangerLight)),
                                    child: const Text('Cancel'),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                                    child: const Text('Re-Schedule'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool active;

  const _TabChip({required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? AppColors.primary : AppColors.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: active ? Colors.white : AppColors.sub)),
        ),
      ),
    );
  }
}
