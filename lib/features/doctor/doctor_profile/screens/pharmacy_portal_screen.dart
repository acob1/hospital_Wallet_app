import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_wallet_app/app_theme.dart';

class PharmacyPortalScreen extends StatefulWidget {
  const PharmacyPortalScreen({super.key});

  @override
  State<PharmacyPortalScreen> createState() => _PharmacyPortalScreenState();
}

class _PharmacyPortalScreenState extends State<PharmacyPortalScreen> {
  int _selectedTab = 0; // 0 = Orders, 1 = Inventory

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                'Pharmacy Portal',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Ernest Chemists · Manage Orders',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.sub,
                ),
              ),
              const SizedBox(height: 20),
              // Stats row
              Row(
                children: const [
                  _StatBox('2', 'PENDING', Color(0xFFF59E0B)),
                  SizedBox(width: 10),
                  _StatBox('1', 'CONFIRMED', Color(0xFF0D6E4F)),
                  SizedBox(width: 10),
                  _StatBox('1', 'DELIVERED', Color(0xFF2563EB)),
                ],
              ),
              const SizedBox(height: 20),
              // Tab row
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: _selectedTab == 0
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: _selectedTab == 0
                              ? Border.all(
                                  color: AppColors.border, width: 1.5)
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Orders',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: _selectedTab == 0
                                ? AppColors.text
                                : AppColors.sub,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = 1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: _selectedTab == 1
                              ? Colors.white
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: _selectedTab == 1
                              ? Border.all(
                                  color: AppColors.primary, width: 1.5)
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Inventory',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: _selectedTab == 1
                                ? AppColors.text
                                : AppColors.sub,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_selectedTab == 0) _buildOrdersTab(),
              if (_selectedTab == 1) _buildInventoryTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrdersTab() {
    return Column(
      children: const [
        _OrderCard(
          name: 'Kofi Agyeman',
          detail: 'Metformin 500mg x 2 · 10 min ago',
          status: 'Pending',
          statusColor: Color(0xFFF59E0B),
          borderColor: Color(0xFFF59E0B),
          showActions: true,
        ),
        SizedBox(height: 12),
        _OrderCard(
          name: 'Ama Serwaa',
          detail: 'Vitamin C 1000mg x 1 · 25 min ago',
          status: 'Pending',
          statusColor: Color(0xFFF59E0B),
          borderColor: Color(0xFFF59E0B),
          showActions: true,
        ),
        SizedBox(height: 12),
        _OrderCard(
          name: 'Kweku Mensah',
          detail: 'Paracetamol 500mg x 3 · 1 hr ago',
          status: 'Confirmed',
          statusColor: Color(0xFF0D6E4F),
          borderColor: Color(0xFF0D6E4F),
          showDelivered: true,
        ),
        SizedBox(height: 12),
        _OrderCard(
          name: 'Esi Boateng',
          detail: 'Ibuprofen 400mg x 1 · 3 hrs ago',
          status: 'Delivered',
          statusColor: Color(0xFF2563EB),
          borderColor: Color(0xFF2563EB),
        ),
      ],
    );
  }

  Widget _buildInventoryTab() {
    const items = [
      ('💊', 'Paracetamol 500mg', 'GH₵ 5', true),
      ('💊', 'Amoxicillin 250mg', 'GH₵ 12', true),
      ('💊', 'Metformin 500mg', 'GH₵ 15', true),
      ('🍊', 'Vitamin C 1000mg', 'GH₵ 25', true),
      ('🍯', 'Cough Syrup', 'GH₵ 18', false),
    ];
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.bg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(item.$1, style: const TextStyle(fontSize: 22)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$2,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.$3,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.sub,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: item.$4
                        ? const Color(0xFFE8F5EF)
                        : const Color(0xFFFDE8EA),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item.$4 ? 'In Stock' : 'Out',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: item.$4
                          ? const Color(0xFF0D6E4F)
                          : const Color(0xFFE63946),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Stat Box ─────────────────────────────────────────────────────────

class _StatBox extends StatelessWidget {
  final String count;
  final String label;
  final Color color;

  const _StatBox(this.count, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              count,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.sub,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Order Card ───────────────────────────────────────────────────────

class _OrderCard extends StatelessWidget {
  final String name;
  final String detail;
  final String status;
  final Color statusColor;
  final Color borderColor;
  final bool showActions;
  final bool showDelivered;

  const _OrderCard({
    required this.name,
    required this.detail,
    required this.status,
    required this.statusColor,
    required this.borderColor,
    this.showActions = false,
    this.showDelivered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(color: borderColor, width: 4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      detail,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.sub,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          if (showActions) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Confirm',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 13, fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.danger,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Reject',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 13, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ],
          if (showDelivered) ...[
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDark,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('Mark Delivered',
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ],
        ],
      ),
    );
  }
}
