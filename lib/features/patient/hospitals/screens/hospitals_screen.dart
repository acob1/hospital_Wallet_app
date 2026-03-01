import 'dart:async';
import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/core/widgets/filter_chip_row.dart';
import 'package:health_wallet_app/core/widgets/type_badge.dart';
import 'package:health_wallet_app/features/patient/hospitals/screens/hospital_detail_screen.dart';

class HospitalsScreen extends StatefulWidget {
  const HospitalsScreen({super.key});

  @override
  State<HospitalsScreen> createState() => _HospitalsScreenState();
}

class _HospitalsScreenState extends State<HospitalsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final PageController _bannerController = PageController();
  String _filter = 'All';
  int _bannerPage = 0;
  Timer? _bannerTimer;

  static const _banners = [
    (
      tag: 'Limited Offer',
      title: 'Gold Plan — 30% Off',
      subtitle:
          'Acacia Health Gold: Dental, Optical, Mental Health & International Evac',
      button: 'Get Quote',
      colors: [Color(0xFF9C27B0), Color(0xFF6A1B9A)],
      shadow: Colors.purple,
    ),
    (
      tag: 'New Partner',
      title: 'Free Health Screening',
      subtitle:
          'Get a free check-up at any MediGuard partner hospital this month',
      button: 'Book Now',
      colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
      shadow: Colors.blue,
    ),
    (
      tag: 'Insurance',
      title: 'Family Cover — 20% Off',
      subtitle:
          'Protect your whole family with comprehensive outpatient & inpatient cover',
      button: 'Learn More',
      colors: [Color(0xFF00897B), Color(0xFF00695C)],
      shadow: Colors.teal,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_bannerController.hasClients) return;
      final next = (_bannerPage + 1) % _banners.length;
      _bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Hospital> get _filteredHospitals {
    var list = mockHospitals;
    if (_filter == 'Public') list = list.where((h) => h.isPublic).toList();
    if (_filter == 'Private') list = list.where((h) => h.isPrivate).toList();
    if (_filter == 'Military') {
      list = list.where((h) => h.isMilitary).toList();
    }
    final q = _searchController.text.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list
          .where(
            (h) =>
                h.name.toLowerCase().contains(q) ||
                h.type.toLowerCase().contains(q),
          )
          .toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      //padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // const Text(
          //   'Hospitals & Facilities',
          //   style: TextStyle(
          //     fontSize: 26,
          //     fontWeight: FontWeight.w800,
          //     color: AppColors.text,
          //   ),
          // ),
          // const SizedBox(height: 6),
          // Text(
          //   'Find and book top healthcare facilities near you',
          //   style: TextStyle(fontSize: 15, color: AppColors.sub),
          // ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search hospitals, clinics...',
                prefixIcon: const Icon(Icons.search_rounded, size: 24),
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
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _bannerController,
              itemCount: _banners.length,
              onPageChanged: (i) => setState(() => _bannerPage = i),
              itemBuilder: (context, index) {
                final b = _banners[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: b.colors,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: b.shadow.withValues(alpha: 0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            b.tag,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          b.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          b.subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.95),
                          ),
                        ),
                        const Spacer(),
                        Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    b.button,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.text,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 18,
                                    color: AppColors.text,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_banners.length, (i) {
              final active = i == _bannerPage;
              return Container(
                width: active ? 18 : 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: active ? AppColors.primary : AppColors.border,
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: FilterChipRow(
              labels: const ['All', 'Public', 'Private', 'Military'],
              selected: _filter,
              onSelected: (t) => setState(() => _filter = t),
            ),
          ),
          const SizedBox(height: 20),
          ..._filteredHospitals.map(
            (h) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: _HospitalCard(
                hospital: h,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => HospitalDetailScreen(hospital: h))),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HospitalCard extends StatelessWidget {
  final Hospital hospital;
  final VoidCallback onTap;

  const _HospitalCard({required this.hospital, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_buildBanner(), _buildDetails()],
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    final color = Color(
      int.parse('FF${hospital.color.substring(1)}', radix: 16),
    );
    return Stack(
      children: [
        Container(
          height: 150,
          width: double.infinity,
          color: color,
          alignment: Alignment.center,
          child: Text(hospital.img, style: const TextStyle(fontSize: 64)),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, size: 16, color: AppColors.gold),
                const SizedBox(width: 4),
                Text(
                  '${hospital.rating}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetails() {
    final tagBg = hospital.isMilitary
        ? AppColors.greenLight
        : (hospital.isPrivate ? AppColors.purpleLight : AppColors.primaryLight);
    final tagFg = hospital.isMilitary
        ? AppColors.green
        : (hospital.isPrivate ? AppColors.purple : AppColors.primary);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            hospital.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 8),
          TypeBadge(
            label: hospital.type,
            backgroundColor: tagBg,
            textColor: tagFg,
          ),
          const SizedBox(height: 12),
          _buildMetaRow(),
        ],
      ),
    );
  }

  Widget _buildMetaRow() {
    return Row(
      children: [
        Icon(Icons.location_on_outlined, size: 16, color: AppColors.sub),
        const SizedBox(width: 2),
        Text(
          hospital.dist,
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
        const SizedBox(width: 16),
        Icon(Icons.hotel_rounded, size: 16, color: AppColors.primary),
        const SizedBox(width: 2),
        Text(
          '${hospital.beds} beds',
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
        const SizedBox(width: 16),
        Icon(Icons.star_rounded, size: 16, color: AppColors.gold),
        const SizedBox(width: 2),
        Text(
          '${hospital.rating} (${hospital.rev})',
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
      ],
    );
  }
}
