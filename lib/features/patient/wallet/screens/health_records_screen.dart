import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class HealthRecordsScreen extends StatefulWidget {
  const HealthRecordsScreen({super.key});

  @override
  State<HealthRecordsScreen> createState() => _HealthRecordsScreenState();
}

class _HealthRecordsScreenState extends State<HealthRecordsScreen> {
  int _tab = 0;
  final _tabs = ['My Records', 'Shared With', 'Requests'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('Health Records'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryDark], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
        ),
        foregroundColor: Colors.white,
      ),
      backgroundColor: AppColors.bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(14)),
              child: const Row(
                children: [
                  Text('\ud83d\udd12', style: TextStyle(fontSize: 18)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Your records are encrypted. Only you control access.',
                      style: TextStyle(fontSize: 12, color: AppColors.green, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: List.generate(_tabs.length, (i) {
                final sel = i == _tab;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _tab = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.card : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: sel ? Border.all(color: AppColors.primary, width: 1.5) : null,
                      ),
                      child: Text(
                        _tabs[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: sel ? AppColors.primary : AppColors.sub,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            if (_tab == 0) ..._buildMyRecords(),
            if (_tab == 1) ..._buildSharedWith(),
            if (_tab == 2) ..._buildRequests(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMyRecords() {
    final records = [
      _RecordData('Lab Report', 'Korle Bu Hospital \u00b7 14 Feb 2026', ['37 Military', 'Ridge Hospital']),
      _RecordData('X-Ray (Chest)', 'Nyaho Medical \u00b7 10 Feb 2026', []),
      _RecordData('Prescription', 'Dr. Ama Mensah \u00b7 8 Feb 2026', ['Ernest Chemists']),
      _RecordData('ECG Report', 'Lister Hospital \u00b7 3 Jan 2026', ['Dr. Kwame Asante']),
      _RecordData('Medical History', 'MediGuard \u00b7 Auto-generated', []),
      _RecordData('Vitals Log', 'Self-reported \u00b7 Ongoing', ['Grace Addo (Nurse)']),
    ];
    return records.map((r) => _RecordTile(record: r)).toList();
  }

  List<Widget> _buildSharedWith() {
    return [
      Text('Records you\'ve shared. Tap to revoke access.', style: TextStyle(fontSize: 13, color: AppColors.sub)),
      const SizedBox(height: 14),
      _SharedCard(title: 'Lab Report', recipients: const ['37 Military', 'Ridge Hospital']),
      _SharedCard(title: 'Prescription', recipients: const ['Ernest Chemists']),
      _SharedCard(title: 'ECG Report', recipients: const ['Dr. Kwame Asante']),
      _SharedCard(title: 'Vitals Log', recipients: const ['Grace Addo (Nurse)']),
    ];
  }

  List<Widget> _buildRequests() {
    return [
      _RequestCard(
        from: '37 Military Hospital',
        requesting: 'Lab Reports, X-Rays',
        status: 'New',
        statusColor: AppColors.gold,
        statusBg: AppColors.goldLight,
        borderColor: AppColors.gold,
        showActions: true,
      ),
      _RequestCard(
        from: 'Dr. Kwame Asante',
        requesting: 'Medical History, Vitals',
        status: 'Approved',
        statusColor: AppColors.green,
        statusBg: AppColors.greenLight,
        borderColor: AppColors.green,
        showActions: false,
      ),
    ];
  }
}

class _RecordData {
  final String title;
  final String subtitle;
  final List<String> shared;
  _RecordData(this.title, this.subtitle, this.shared);
}

class _RecordTile extends StatelessWidget {
  final _RecordData record;
  const _RecordTile({required this.record});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
                const SizedBox(height: 2),
                Text(record.subtitle, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                if (record.shared.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: record.shared
                        .map((s) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: AppColors.blueLight, borderRadius: BorderRadius.circular(8)),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text('\ud83c\udfe5', style: TextStyle(fontSize: 10)),
                                  const SizedBox(width: 4),
                                  Text(s, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.blue)),
                                ],
                              ),
                            ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Share', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _SharedCard extends StatelessWidget {
  final String title;
  final List<String> recipients;
  const _SharedCard({required this.title, required this.recipients});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 10),
          ...recipients.map((r) => Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(r, style: const TextStyle(fontSize: 14, color: AppColors.text)),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.danger,
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Revoke', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  if (r != recipients.last) const Divider(height: 1, color: AppColors.border),
                ],
              )),
        ],
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  final String from;
  final String requesting;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final Color borderColor;
  final bool showActions;

  const _RequestCard({
    required this.from,
    required this.requesting,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.borderColor,
    required this.showActions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 5,
            height: showActions ? 130 : 90,
            decoration: BoxDecoration(
              color: borderColor,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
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
                      Expanded(child: Text(from, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(8)),
                        child: Text(status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Requesting: $requesting', style: const TextStyle(fontSize: 13, color: AppColors.sub)),
                  if (showActions) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.green,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text('Approve', style: TextStyle(fontSize: 13)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.danger,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text('Deny', style: TextStyle(fontSize: 13)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
