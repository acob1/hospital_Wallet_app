import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class VitalsTrackerScreen extends StatefulWidget {
  const VitalsTrackerScreen({super.key});

  @override
  State<VitalsTrackerScreen> createState() => _VitalsTrackerScreenState();
}

class _VitalsTrackerScreenState extends State<VitalsTrackerScreen> {
  int _tab = 0;
  final _tabs = ['Log Vitals', 'History', 'Trends'];

  final _systolicCtrl = TextEditingController();
  final _diastolicCtrl = TextEditingController();
  final _glucoseCtrl = TextEditingController();
  final _weightCtrl = TextEditingController();
  final _tempCtrl = TextEditingController();
  final _pulseCtrl = TextEditingController();

  @override
  void dispose() {
    _systolicCtrl.dispose();
    _diastolicCtrl.dispose();
    _glucoseCtrl.dispose();
    _weightCtrl.dispose();
    _tempCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('\u2764\ufe0f Vitals Tracker'),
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
            Row(
              children: List.generate(_tabs.length, (i) {
                final sel = i == _tab;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _tab = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: sel ? AppColors.card : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: sel ? Border.all(color: AppColors.primary, width: 1.5) : null,
                      ),
                      child: Text(
                        _tabs[i],
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: sel ? AppColors.primary : AppColors.sub),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            if (_tab == 0) _buildLogVitals(),
            if (_tab == 1) _buildHistory(),
            if (_tab == 2) _buildTrends(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogVitals() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.blueLight, borderRadius: BorderRadius.circular(14)),
          child: const Row(
            children: [
              Text('\ud83d\udc69\u200d\u2695\ufe0f', style: TextStyle(fontSize: 22)),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Assigned: Grace Addo (Nurse)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                    Text('Will be notified of abnormal readings', style: TextStyle(fontSize: 11, color: AppColors.sub)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: _VitalField(label: 'Systolic (mmHg)', hint: 'e.g. 130', controller: _systolicCtrl)),
            const SizedBox(width: 12),
            Expanded(child: _VitalField(label: 'Diastolic (mmHg)', hint: 'e.g. 85', controller: _diastolicCtrl)),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(child: _VitalField(label: 'Glucose (mg/dL)', hint: 'e.g. 120', controller: _glucoseCtrl)),
            const SizedBox(width: 12),
            Expanded(child: _VitalField(label: 'Weight (kg)', hint: 'e.g. 78', controller: _weightCtrl)),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(child: _VitalField(label: 'Temperature (\u00b0C)', hint: 'e.g. 36.8', controller: _tempCtrl)),
            const SizedBox(width: 12),
            Expanded(child: _VitalField(label: 'Pulse (bpm)', hint: 'e.g. 72', controller: _pulseCtrl)),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Vitals saved!'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text("Save Today's Vitals", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }

  Widget _buildHistory() {
    final entries = [
      _VitalEntry('15 Feb', 'Borderline', AppColors.gold, AppColors.goldLight, '130/85', '142', '78', '72', '36.8'),
      _VitalEntry('14 Feb', 'Normal', AppColors.green, AppColors.greenLight, '128/82', '138', '78.2', '70', '36.7'),
      _VitalEntry('13 Feb', 'Borderline', AppColors.gold, AppColors.goldLight, '135/88', '155', '78.5', '74', '36.9'),
      _VitalEntry('12 Feb', 'Normal', AppColors.green, AppColors.greenLight, '125/80', '130', '78.1', '68', '36.7'),
    ];
    return Column(
      children: entries.map((e) => _HistoryCard(entry: e)).toList(),
    );
  }

  Widget _buildTrends() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Last 6 days overview', style: TextStyle(fontSize: 13, color: AppColors.sub)),
        const SizedBox(height: 16),
        _TrendChart(
          title: 'Blood Pressure',
          normal: 'Normal: < 130 mmHg',
          color: AppColors.danger,
          values: const [138, 142, 125, 135, 128, 130],
          days: const [10, 11, 12, 13, 14, 15],
        ),
        const SizedBox(height: 16),
        _TrendChart(
          title: 'Blood Glucose',
          normal: 'Normal: 70-140 mg/dL',
          color: AppColors.blue,
          values: const [165, 180, 130, 155, 138, 142],
          days: const [10, 11, 12, 13, 14, 15],
        ),
        const SizedBox(height: 16),
        _TrendChart(
          title: 'Pulse',
          normal: 'Normal: 60-100 bpm',
          color: AppColors.green,
          values: const [78, 82, 68, 74, 70, 72],
          days: const [10, 11, 12, 13, 14, 15],
        ),
      ],
    );
  }
}

class _VitalField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;

  const _VitalField({required this.label, required this.hint, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.sub)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.sub.withValues(alpha: 0.5)),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}

class _VitalEntry {
  final String date;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final String bp;
  final String glucose;
  final String weight;
  final String pulse;
  final String temp;
  _VitalEntry(this.date, this.status, this.statusColor, this.statusBg, this.bp, this.glucose, this.weight, this.pulse, this.temp);
}

class _HistoryCard extends StatelessWidget {
  final _VitalEntry entry;
  const _HistoryCard({required this.entry});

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
            height: 160,
            decoration: BoxDecoration(
              color: entry.statusColor,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text('\ud83d\udcc5', style: TextStyle(fontSize: 14)),
                          const SizedBox(width: 4),
                          Text(entry.date, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: entry.statusBg, borderRadius: BorderRadius.circular(8)),
                        child: Text(entry.status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: entry.statusColor)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _VitalChip('BP', entry.bp, 'mmHg'),
                      const SizedBox(width: 8),
                      _VitalChip('Glucose', entry.glucose, 'mg/dL'),
                      const SizedBox(width: 8),
                      _VitalChip('Weight', entry.weight, 'kg'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _VitalChip('Pulse', entry.pulse, 'bpm'),
                      const SizedBox(width: 8),
                      _VitalChip('Temp', entry.temp, '\u00b0C'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VitalChip extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  const _VitalChip(this.label, this.value, this.unit);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.sub)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.text)),
            Text(unit, style: const TextStyle(fontSize: 9, color: AppColors.sub)),
          ],
        ),
      ),
    );
  }
}

class _TrendChart extends StatelessWidget {
  final String title;
  final String normal;
  final Color color;
  final List<int> values;
  final List<int> days;

  const _TrendChart({
    required this.title,
    required this.normal,
    required this.color,
    required this.values,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = values.reduce((a, b) => a > b ? a : b);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
              Text(normal, style: const TextStyle(fontSize: 11, color: AppColors.sub)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(values.length, (i) {
              final h = (values[i] / maxVal) * 80;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      Text('${values[i]}', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
                      const SizedBox(height: 4),
                      Container(
                        height: h,
                        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
                      ),
                      const SizedBox(height: 4),
                      Text('${days[i]}', style: const TextStyle(fontSize: 10, color: AppColors.sub)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
