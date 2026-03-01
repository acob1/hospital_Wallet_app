import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/features/settings/screens/med_adherence_screen.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _ReminderItem {
  final int id;
  final String med;
  final String time;
  final String freq;
  bool active;
  final String? buddy;

  _ReminderItem({
    required this.id,
    required this.med,
    required this.time,
    required this.freq,
    this.active = true,
    this.buddy,
  });
}

class _RemindersScreenState extends State<RemindersScreen> {
  late List<_ReminderItem> _reminders;

  @override
  void initState() {
    super.initState();
    _reminders = [
      _ReminderItem(id: 1, med: 'Metformin 500mg', time: '08:00 AM', freq: 'Twice daily', active: true, buddy: 'Ama Serwaa'),
      _ReminderItem(id: 2, med: 'Amlodipine 5mg', time: '07:00 AM', freq: 'Once daily', active: true, buddy: null),
      _ReminderItem(id: 3, med: 'Atorvastatin 20mg', time: '09:00 PM', freq: 'Once daily', active: false, buddy: 'Kweku Mensah'),
    ];
  }

  void _toggle(int id) {
    setState(() {
      for (var r in _reminders) {
        if (r.id == id) {
          r.active = !r.active;
          break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text(
            'Never miss a dose — we\'ll remind you and your buddy',
            style: TextStyle(fontSize: 13, color: AppColors.sub),
          ),
          const SizedBox(height: 16),
          ..._reminders.map((r) => _ReminderCard(
                reminder: r,
                onToggle: () => _toggle(r.id),
              )),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _showAddReminder(context),
              icon: const Icon(Icons.add_rounded, size: 20),
              label: const Text('Add Reminder'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(
              backgroundColor: AppColors.bg,
              appBar: AppBar(
                leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
                title: const Text('AI Adherence Insights'),
              ),
              body: const MedAdherenceScreen(),
            ))),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('📊 AI Adherence Insights'),
          ),
        ],
      ),
    );
  }

  void _showAddReminder(BuildContext context) {
    String med = '';
    String time = '08:00';
    String freq = 'Once daily';
    String buddy = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) {
          return Container(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Center(
                    child: SizedBox(
                      width: 40,
                      height: 4,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.all(Radius.circular(2)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('New Reminder', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Medication Name',
                      hintText: 'e.g. Metformin 500mg',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                    ),
                    onChanged: (v) => med = v,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Time',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                    ),
                    onChanged: (v) => time = v,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: freq,
                    decoration: const InputDecoration(
                      labelText: 'Frequency',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                    ),
                    items: ['Once daily', 'Twice daily', '3 times daily', 'Weekly']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) => freq = v ?? freq,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Reminder Buddy (optional)',
                      hintText: 'Name or phone number',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
                    ),
                    onChanged: (v) => buddy = v,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () {
                      if (med.isNotEmpty) {
                        setState(() {
                          _reminders.add(_ReminderItem(
                            id: DateTime.now().millisecondsSinceEpoch,
                            med: med,
                            time: time,
                            freq: freq,
                            active: true,
                            buddy: buddy.isEmpty ? null : buddy,
                          ));
                        });
                        Navigator.pop(ctx);
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text('Save Reminder'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  final _ReminderItem reminder;
  final VoidCallback onToggle;

  const _ReminderCard({required this.reminder, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: reminder.active ? AppColors.greenLight : AppColors.bg,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: const Text('💊', style: TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Opacity(
              opacity: reminder.active ? 1 : 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reminder.med,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '⏰ ${reminder.time} · ${reminder.freq}',
                    style: TextStyle(fontSize: 12, color: AppColors.sub),
                  ),
                  if (reminder.buddy != null)
                    Text(
                      '👥 Buddy: ${reminder.buddy}',
                      style: TextStyle(fontSize: 11, color: AppColors.blue),
                    ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 26,
              decoration: BoxDecoration(
                color: reminder.active ? AppColors.green : AppColors.border,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Align(
                alignment: reminder.active ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 2, offset: Offset(0, 1)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
