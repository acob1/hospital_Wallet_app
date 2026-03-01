import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class MedicalHistoryRecord {
  final String category;
  final String doctor;
  final String facility;
  final String date;
  final String diagnosis;
  final String description;
  final String visitType; // 'Routine' or 'Emergency'
  final List<String> medications;
  final Color categoryColor;

  const MedicalHistoryRecord({
    required this.category,
    required this.doctor,
    required this.facility,
    required this.date,
    required this.diagnosis,
    required this.description,
    required this.visitType,
    required this.medications,
    required this.categoryColor,
  });
}

const _records = [
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '10 Feb 2026',
    diagnosis: 'Type 2 Diabetes (elevated HbA1c)',
    description:
        'Routine diabetes check. HbA1c slightly elevated at 7.2%. Recommended dietary adjustment.',
    visitType: 'Routine',
    medications: ['Metformin 500mg', 'Atorvastatin 20mg'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '15 Jan 2026',
    diagnosis: 'Essential Hypertension (controlled)',
    description:
        'BP stable at 138/88. Continue current medication. Follow-up in 3 months.',
    visitType: 'Routine',
    medications: ['Amlodipine 5mg'],
    categoryColor: AppColors.blue,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '3 Jan 2026',
    diagnosis: 'Dizziness \u2014 likely medication-related',
    description:
        'Reported dizziness and lightheadedness. Chest X-ray ordered and results were normal. Likely related to\u2026',
    visitType: 'Routine',
    medications: ['Amlodipine 5mg (reduced from 10mg)'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Emergency',
    doctor: 'Dr. Efua Boateng',
    facility: 'Ridge Hospital (A&E)',
    date: '10 Dec 2025',
    diagnosis: 'Severe Hypoglycemia',
    description:
        'Hypoglycemia episode. Glucose was 52 mg/dL. Treated with IV dextrose. Patient stabilised within 30 minutes.',
    visitType: 'Emergency',
    medications: ['Glucose tablets', 'Adjusted Metformin schedule'],
    categoryColor: AppColors.danger,
  ),
  MedicalHistoryRecord(
    category: 'Dermatology',
    doctor: 'Dr. Yaw Osei',
    facility: 'Trust Hospital',
    date: '20 Nov 2025',
    diagnosis: 'Contact Dermatitis',
    description:
        'Presented with recurring skin rash on forearms. Diagnosed as contact dermatitis.',
    visitType: 'Routine',
    medications: ['Hydrocortisone cream 1%'],
    categoryColor: AppColors.accent,
  ),
  MedicalHistoryRecord(
    category: 'Visit',
    doctor: 'Dr. Ama Mensah',
    facility: 'Nyaho Medical Centre',
    date: '5 Oct 2025',
    diagnosis: 'Routine wellness \u2014 stable chronic conditions',
    description:
        'Annual wellness exam. All routine blood work ordered. Generally stable health.',
    visitType: 'Routine',
    medications: ['No changes'],
    categoryColor: AppColors.green,
  ),
  MedicalHistoryRecord(
    category: 'Cardiology',
    doctor: 'Dr. Kwame Asante',
    facility: 'Korle Bu Teaching Hospital',
    date: '12 Aug 2025',
    diagnosis: 'Hypertension review \u2014 echo normal',
    description:
        '6-month cardiology review. Echocardiogram shows normal function. BP slightly elevated.',
    visitType: 'Routine',
    medications: ['Amlodipine 10mg'],
    categoryColor: AppColors.blue,
  ),
];

class MedicalHistoryScreen extends StatefulWidget {
  const MedicalHistoryScreen({super.key});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
  int _selectedFilter = 0;
  final TextEditingController _searchController = TextEditingController();

  static const _filters = ['All', 'Visit', 'Cardiology', 'Emergency', 'Dermatology'];
  static const _filterColors = [
    AppColors.primary,
    AppColors.green,
    AppColors.blue,
    AppColors.danger,
    AppColors.accent,
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MedicalHistoryRecord> _filteredRecords() {
    var list = _records.toList();
    if (_selectedFilter > 0) {
      list = list.where((r) => r.category == _filters[_selectedFilter]).toList();
    }
    final q = _searchController.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list
          .where((r) =>
              r.doctor.toLowerCase().contains(q) ||
              r.diagnosis.toLowerCase().contains(q) ||
              r.facility.toLowerCase().contains(q) ||
              r.category.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredRecords();
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Medical History',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          // Top gradient bar continuation
          Container(
            width: double.infinity,
            height: 8,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryDark, AppColors.primary],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_records.length} records \u00b7 Tap for full details',
                    style: TextStyle(fontSize: 14, color: AppColors.sub),
                  ),
                  const SizedBox(height: 16),
                  // Search bar
                  TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search by doctor, diagnosis, facility...',
                      hintStyle: TextStyle(color: AppColors.sub, fontSize: 14),
                      prefixIcon: const Icon(Icons.search_rounded, size: 24, color: AppColors.sub),
                      filled: true,
                      fillColor: AppColors.card,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.border, width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.primary, width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Filter chips
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _filters.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final isSelected = index == _selectedFilter;
                        final color = _filterColors[index];
                        final label = index == 0
                            ? '${_filters[index]} (${_records.length})'
                            : _filters[index];
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => setState(() => _selectedFilter = index),
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? color : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected ? color : AppColors.border,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? Colors.white : AppColors.sub,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Record cards
                  for (final record in filtered) ...[
                    _RecordCard(record: record),
                    const SizedBox(height: 16),
                  ],
                  if (filtered.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Text(
                          'No records found',
                          style: TextStyle(fontSize: 15, color: AppColors.sub),
                        ),
                      ),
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

class _RecordCard extends StatelessWidget {
  final MedicalHistoryRecord record;

  const _RecordCard({required this.record});

  @override
  Widget build(BuildContext context) {
    final isEmergency = record.visitType == 'Emergency';
    final badgeBg = isEmergency ? AppColors.dangerLight : AppColors.greenLight;
    final badgeFg = isEmergency ? AppColors.danger : AppColors.green;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: record.categoryColor,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                record.category,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${record.doctor} \u00b7 ${record.facility}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.sub,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: badgeBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                record.visitType,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: badgeFg,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              record.date,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.sub,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      record.diagnosis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      record.description,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.sub,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: record.medications
                          .map(
                            (med) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.greenLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '\ud83d\udc8a $med',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.green,
                                ),
                              ),
                            ),
                          )
                          .toList(),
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
