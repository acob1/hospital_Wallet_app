import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class InsuranceClaimsScreen extends StatefulWidget {
  const InsuranceClaimsScreen({super.key});

  @override
  State<InsuranceClaimsScreen> createState() => _InsuranceClaimsScreenState();
}

class _InsuranceClaimsScreenState extends State<InsuranceClaimsScreen> {
  int _tab = 0;
  final _tabs = ['New Claim', 'History'];

  String _provider = 'NHIS';
  String _claimType = 'Consultation';
  final _hospitalCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  DateTime? _serviceDate;

  @override
  void dispose() {
    _hospitalCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('Insurance Claims'),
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
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i == 0 ? 8 : 0),
                    child: GestureDetector(
                      onTap: () => setState(() => _tab = i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: sel ? AppColors.card : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                          border: sel ? Border.all(color: AppColors.primary, width: 1.5) : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _tabs[i],
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: sel ? AppColors.primary : AppColors.sub),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            if (_tab == 0) _buildNewClaim(),
            if (_tab == 1) _buildHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildNewClaim() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Insurance Provider'),
        const SizedBox(height: 6),
        _dropdown(_provider, ['NHIS', 'Acacia Health - Gold', 'Metropolitan'], (v) => setState(() => _provider = v)),
        const SizedBox(height: 16),
        _label('Claim Type'),
        const SizedBox(height: 6),
        _dropdown(_claimType, ['Consultation', 'Lab Tests', 'Surgery', 'Medication', 'Emergency'], (v) => setState(() => _claimType = v)),
        const SizedBox(height: 16),
        _label('Healthcare Provider'),
        const SizedBox(height: 6),
        TextField(
          controller: _hospitalCtrl,
          decoration: InputDecoration(
            hintText: 'Hospital or clinic name',
            hintStyle: TextStyle(color: AppColors.sub.withValues(alpha: 0.5)),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 16),
        _label('Amount (GH\u20b5)'),
        const SizedBox(height: 6),
        TextField(
          controller: _amountCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: 'Amount',
            hintStyle: TextStyle(color: AppColors.sub.withValues(alpha: 0.5)),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 16),
        _label('Date of Service'),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () async {
            final d = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2025),
              lastDate: DateTime.now(),
            );
            if (d != null) setState(() => _serviceDate = d);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _serviceDate != null
                      ? '${_serviceDate!.day.toString().padLeft(2, '0')}/${_serviceDate!.month.toString().padLeft(2, '0')}/${_serviceDate!.year}'
                      : 'dd/mm/yyyy',
                  style: TextStyle(fontSize: 14, color: _serviceDate != null ? AppColors.text : AppColors.sub.withValues(alpha: 0.5)),
                ),
                const Icon(Icons.calendar_today_rounded, size: 18, color: AppColors.sub),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        _label('Upload Receipt / Documents'),
        const SizedBox(height: 6),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Attach Files', style: TextStyle(fontSize: 13)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Claim submitted!'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.green,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Submit Claim', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }

  Widget _buildHistory() {
    final claims = [
      _ClaimData('Consultation', 'Korle Bu \u00b7 14 Feb 2026', 'NHIS', 'GH\u20b5 45', 'Pending', AppColors.gold, AppColors.goldLight),
      _ClaimData('Lab Tests', 'Nyaho Medical \u00b7 10 Feb 2026', 'Acacia Gold', 'GH\u20b5 120', 'Approved', AppColors.blue, AppColors.blueLight),
      _ClaimData('Surgery', 'Ridge Hospital \u00b7 5 Jan 2026', 'Acacia Gold', 'GH\u20b5 2,500', 'Paid', AppColors.green, AppColors.greenLight),
    ];
    return Column(
      children: claims.map((c) => _ClaimCard(claim: c)).toList(),
    );
  }

  Widget _label(String text) {
    return Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.sub));
  }

  Widget _dropdown(String value, List<String> items, ValueChanged<String> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.sub),
          items: items.map((s) => DropdownMenuItem(value: s, child: Text(s, style: const TextStyle(fontSize: 14)))).toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _ClaimData {
  final String type;
  final String detail;
  final String provider;
  final String amount;
  final String status;
  final Color statusColor;
  final Color statusBg;
  _ClaimData(this.type, this.detail, this.provider, this.amount, this.status, this.statusColor, this.statusBg);
}

class _ClaimCard extends StatelessWidget {
  final _ClaimData claim;
  const _ClaimCard({required this.claim});

  Color get _borderColor {
    if (claim.status == 'Pending') return AppColors.gold;
    if (claim.status == 'Approved') return AppColors.blue;
    return AppColors.green;
  }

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
            height: 100,
            decoration: BoxDecoration(
              color: _borderColor,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(claim.type, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
                        const SizedBox(height: 2),
                        Text(claim.detail, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                        const SizedBox(height: 6),
                        Text(claim.provider, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(claim.amount, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.text)),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: claim.statusBg, borderRadius: BorderRadius.circular(8)),
                        child: Text(claim.status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: claim.statusColor)),
                      ),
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
