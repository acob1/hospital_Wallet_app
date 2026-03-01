import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class PrescriptionsScreen extends StatefulWidget {
  const PrescriptionsScreen({super.key});

  @override
  State<PrescriptionsScreen> createState() => _PrescriptionsScreenState();
}

class _PrescriptionsScreenState extends State<PrescriptionsScreen> {
  int _tab = 0;
  final _tabs = ['Active', 'At Pharmacy', 'Fulfilled'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                      style: TextStyle(
                        fontSize: 14,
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
          if (_tab == 0) ..._buildActive(),
          if (_tab == 1) ..._buildAtPharmacy(),
          if (_tab == 2) ..._buildFulfilled(),
        ],
      ),
    );
  }

  List<Widget> _buildActive() {
    return [
      _PrescriptionCard(
        doc: 'Dr. Ama Mensah',
        date: '14 Feb 2026',
        status: 'Active',
        statusColor: AppColors.green,
        statusBg: AppColors.greenLight,
        borderColor: AppColors.green,
        meds: const [
          ('Metformin 500mg', '2x daily with meals \u00b7 60 tablets \u00b7 30 days'),
          ('Amlodipine 5mg', '1x daily, morning \u00b7 30 tablets \u00b7 30 days'),
        ],
        showSendButton: true,
      ),
    ];
  }

  List<Widget> _buildAtPharmacy() {
    return [
      _PrescriptionCard(
        doc: 'Dr. Kwame Asante',
        date: '10 Feb 2026',
        status: 'At Pharmacy',
        statusColor: AppColors.blue,
        statusBg: AppColors.blueLight,
        borderColor: AppColors.blue,
        meds: const [
          ('Atorvastatin 20mg', '1x daily at bedtime \u00b7 30 tablets \u00b7 30 days'),
        ],
        pharmacy: 'Ernest Chemists',
      ),
    ];
  }

  List<Widget> _buildFulfilled() {
    return [
      _PrescriptionCard(
        doc: 'Dr. Efua Boateng',
        date: '3 Jan 2026',
        status: 'Completed',
        statusColor: AppColors.sub,
        statusBg: AppColors.bg,
        borderColor: AppColors.sub,
        meds: const [
          ('Amoxicillin 500mg', '3x daily for 7 days \u00b7 21 capsules \u00b7 7 days'),
          ('Ibuprofen 400mg', 'As needed for pain \u00b7 10 tablets \u00b7 5 days'),
        ],
        pharmacy: 'Kama Health',
      ),
    ];
  }
}

class _PrescriptionCard extends StatelessWidget {
  final String doc;
  final String date;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final Color borderColor;
  final List<(String, String)> meds;
  final bool showSendButton;
  final String? pharmacy;

  const _PrescriptionCard({
    required this.doc,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.borderColor,
    required this.meds,
    this.showSendButton = false,
    this.pharmacy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 5,
            height: 160 + (meds.length - 1) * 60.0,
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
                      Text(doc, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(8)),
                        child: Text(status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(date, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                  const SizedBox(height: 12),
                  ...meds.map((m) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          children: [
                            const Text('\ud83d\udc8a', style: TextStyle(fontSize: 16)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(m.$1, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                                  Text(m.$2, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )),
                  if (showSendButton)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('Send to Pharmacy', style: TextStyle(fontSize: 13)),
                      ),
                    ),
                  if (pharmacy != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        children: [
                          const Text('\ud83d\udccd', style: TextStyle(fontSize: 14)),
                          const SizedBox(width: 4),
                          Text(pharmacy!, style: const TextStyle(fontSize: 13, color: AppColors.sub)),
                        ],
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
