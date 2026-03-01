import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/features/profile/data/medical_records_data.dart';
import 'package:intl/intl.dart';

class MedicalHistoryScreen extends StatefulWidget {
  const MedicalHistoryScreen({super.key});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
  int _selectedFilter = 0;
  final TextEditingController _searchController = TextEditingController();

  // Period filter
  String _selectedPeriod = 'All';
  DateTime? _rangeFrom;
  DateTime? _rangeTo;

  static const _periods = [
    'All',
    'Today',
    'Yesterday',
    'This week',
    'Last week',
    'This month',
    'Last month',
    'This year',
    'Last year',
    'Range',
  ];

  static const _types = ['All', 'Visit', 'Cardiology', 'Emergency', 'Dermatology'];
  static const _filters = ['All', 'Visit', 'Cardiology', 'Emergency', 'Dermatology'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Parse record date string like '10 Feb 2026' to DateTime.
  DateTime? _parseDate(String dateStr) {
    try {
      return DateFormat('d MMM yyyy').parse(dateStr);
    } catch (_) {
      return null;
    }
  }

  /// Set _rangeFrom/_rangeTo based on selected period preset.
  void _applyPeriodDates(String period) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    switch (period) {
      case 'Today':
        _rangeFrom = today;
        _rangeTo = today;
      case 'Yesterday':
        final y = today.subtract(const Duration(days: 1));
        _rangeFrom = y;
        _rangeTo = y;
      case 'This week':
        _rangeFrom = today.subtract(Duration(days: today.weekday - 1));
        _rangeTo = today;
      case 'Last week':
        final thisWeekStart = today.subtract(Duration(days: today.weekday - 1));
        _rangeFrom = thisWeekStart.subtract(const Duration(days: 7));
        _rangeTo = thisWeekStart.subtract(const Duration(days: 1));
      case 'This month':
        _rangeFrom = DateTime(now.year, now.month, 1);
        _rangeTo = today;
      case 'Last month':
        _rangeFrom = DateTime(now.year, now.month - 1, 1);
        _rangeTo = DateTime(now.year, now.month, 0); // last day of prev month
      case 'This year':
        _rangeFrom = DateTime(now.year, 1, 1);
        _rangeTo = today;
      case 'Last year':
        _rangeFrom = DateTime(now.year - 1, 1, 1);
        _rangeTo = DateTime(now.year - 1, 12, 31);
      case 'Range':
        // keep existing _rangeFrom/_rangeTo or null
        break;
      default:
        _rangeFrom = null;
        _rangeTo = null;
    }
  }

  /// Get date range from the current _rangeFrom/_rangeTo.
  ({DateTime start, DateTime end})? _getDateRange() {
    if (_selectedPeriod == 'All') return null;
    if (_rangeFrom != null && _rangeTo != null) {
      return (
        start: _rangeFrom!,
        end: _rangeTo!.add(const Duration(days: 1)),
      );
    }
    return null;
  }

  List<MedicalHistoryRecord> _filteredRecords() {
    var list = medicalRecords.toList();

    // Period filter
    final range = _getDateRange();
    if (range != null) {
      list = list.where((r) {
        final d = _parseDate(r.date);
        if (d == null) return false;
        return !d.isBefore(range.start) && d.isBefore(range.end);
      }).toList();
    }

    // Type filter
    if (_selectedFilter > 0) {
      list = list.where((r) => r.category == _filters[_selectedFilter]).toList();
    }

    // Search filter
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

  Future<void> _pickDate({required bool isFrom}) async {
    final initial = isFrom
        ? (_rangeFrom ?? DateTime.now())
        : (_rangeTo ?? DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppColors.text,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          _rangeFrom = picked;
        } else {
          _rangeTo = picked;
        }
      });
    }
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
                  // ── Select Period & Type row ──
                  Row(
                    children: [
                      Expanded(
                        child: _FilterDropdown(
                          label: _selectedPeriod == 'All'
                              ? 'Select Period'
                              : _selectedPeriod,
                          icon: Icons.calendar_today_rounded,
                          items: _periods,
                          selected: _selectedPeriod,
                          onSelected: (val) {
                            setState(() {
                              _selectedPeriod = val;
                              _applyPeriodDates(val);
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _FilterDropdown(
                          label: _selectedFilter == 0
                              ? 'Type'
                              : _filters[_selectedFilter],
                          icon: Icons.filter_list_rounded,
                          items: _types,
                          selected: _types[_selectedFilter],
                          onSelected: (val) {
                            setState(() {
                              _selectedFilter = _types.indexOf(val);
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  // From / To date pickers for any period except All
                  if (_selectedPeriod == 'Range') ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _pickDate(isFrom: true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.primary.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.date_range_rounded,
                                    size: 18,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _rangeFrom != null
                                        ? DateFormat('dd MMM yyyy')
                                            .format(_rangeFrom!)
                                        : 'From',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _pickDate(isFrom: false),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.primary.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.date_range_rounded,
                                    size: 18,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _rangeTo != null
                                        ? DateFormat('dd MMM yyyy')
                                            .format(_rangeTo!)
                                        : 'To',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    '${_filteredRecords().length} records \u00b7 Tap for full details',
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

// ─── Filter Dropdown Button ──────────────────────────────────────────────────

class _FilterDropdown extends StatelessWidget {
  final String label;
  final IconData icon;
  final List<String> items;
  final String selected;
  final ValueChanged<String> onSelected;

  const _FilterDropdown({
    required this.label,
    required this.icon,
    required this.items,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = selected != 'All';
    return GestureDetector(
      onTap: () => _showDropdown(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.primary,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: Colors.white),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: Colors.white70,
            ),
          ],
        ),
      ),
    );
  }

  void _showDropdown(BuildContext context) {
    final title = label.contains('Period') || items.length > 5
        ? 'Select Period'
        : 'Select Type';
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(ctx).size.height * 0.6,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: items.length,
                  itemBuilder: (ctx, index) {
                    final item = items[index];
                    final isSelected = item == selected;
                    return InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        onSelected(item);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        color: isSelected
                            ? AppColors.primaryLight
                            : Colors.transparent,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                item,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.text,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_rounded,
                                size: 20,
                                color: AppColors.primary,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                height: MediaQuery.of(ctx).padding.bottom + 16,
              ),
            ],
          ),
        );
      },
    );
  }
}
