import 'dart:async';
import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';

class AmbulanceScreen extends StatefulWidget {
  const AmbulanceScreen({super.key});

  @override
  State<AmbulanceScreen> createState() => _AmbulanceScreenState();
}

class _AmbulanceScreenState extends State<AmbulanceScreen> with SingleTickerProviderStateMixin {
  int _tabIndex = 0;
  bool _dispatched = false;
  double _ambEta = 6;
  double _ambPos = 0;
  Timer? _timer;
  String? _subPlan;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startDispatch() {
    setState(() {
      _dispatched = true;
      _ambEta = 6;
      _ambPos = 0;
    });
    _timer = Timer.periodic(const Duration(milliseconds: 600), (_) {
      if (!mounted) return;
      setState(() {
        _ambPos = (_ambPos + 2).clamp(0, 100);
        _ambEta = (_ambEta - 0.2).clamp(0, 10);
      });
    });
  }

  void _cancelDispatch() {
    _timer?.cancel();
    setState(() {
      _dispatched = false;
      _ambPos = 0;
      _ambEta = 6;
    });
  }

  static const List<Map<String, dynamic>> _vendors = [
    {'id': 1, 'name': 'Ghana Ambulance Service', 'type': 'Government', 'eta': '8-12 min', 'price': 'Free (NHIS)', 'img': '🚑', 'color': 'danger', 'rating': 4.4},
    {'id': 2, 'name': 'Ambex Emergency', 'type': 'Private', 'eta': '5-8 min', 'price': 'GH₵ 200', 'img': '🏥', 'color': 'blue', 'rating': 4.8},
    {'id': 3, 'name': 'MediFlight Ghana', 'type': 'Air Ambulance', 'eta': '15-25 min', 'price': 'GH₵ 5,000', 'img': '🚁', 'color': 'purple', 'rating': 4.9},
  ];

  static const List<Map<String, dynamic>> _premPlans = [
    {'name': 'Basic Response', 'price': 'GH₵ 25/mo', 'features': ['Priority dispatch', 'GPS tracking', '5 free trips/yr']},
    {'name': 'Family Shield', 'price': 'GH₵ 60/mo', 'features': ['Covers 4 family members', 'Unlimited trips', 'Air ambulance discount', '24/7 nurse hotline']},
    {'name': 'Premium Evac', 'price': 'GH₵ 150/mo', 'features': ['All Family Shield benefits', 'Air ambulance included', 'International evacuation', 'Dedicated dispatcher']},
  ];

  @override
  Widget build(BuildContext context) {
    if (_dispatched) {
      return _buildDispatchedView();
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          _buildTabs(),
          const SizedBox(height: 16),
          if (_tabIndex == 0) _buildDispatchTab(),
          if (_tabIndex == 1) _buildPremiumTab(),
          if (_tabIndex == 2) _buildVendorsTab(),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      children: [
        _TabChip(label: 'Emergency', selected: _tabIndex == 0, onTap: () => setState(() => _tabIndex = 0)),
        const SizedBox(width: 8),
        _TabChip(label: 'Premium Plans', selected: _tabIndex == 1, onTap: () => setState(() => _tabIndex = 1)),
        const SizedBox(width: 8),
        _TabChip(label: 'Providers', selected: _tabIndex == 2, onTap: () => setState(() => _tabIndex = 2)),
      ],
    );
  }

  Widget _buildDispatchTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _startDispatch,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.danger, Color(0xFFC1121F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.danger.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🚨', style: TextStyle(fontSize: 24)),
                  SizedBox(width: 12),
                  Text(
                    'Request Ambulance NOW',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Your location, medical info & insurance will be shared automatically with the nearest available ambulance.',
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
        const SizedBox(height: 16),
        const Text('Nearby Services', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        ..._vendors.map((v) => _VendorCard(
              name: v['name'],
              type: v['type'],
              eta: v['eta'],
              price: v['price'],
              img: v['img'],
              rating: v['rating'],
            )),
      ],
    );
  }

  Widget _buildPremiumTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Subscribe for priority ambulance access',
          style: TextStyle(fontSize: 13, color: AppColors.sub),
        ),
        const SizedBox(height: 16),
        ..._premPlans.asMap().entries.map((e) {
          final i = e.key;
          final p = e.value;
          final borderColor = i == 0 ? AppColors.green : i == 1 ? AppColors.blue : AppColors.purple;
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border(left: BorderSide(color: borderColor, width: 4)),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(p['name'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    Text(p['price'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.green)),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: (p['features'] as List<String>)
                      .map((f) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.bg,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text('✓ $f', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => setState(() => _subPlan = _subPlan == p['name'] ? null : p['name']),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: Text(_subPlan == p['name'] ? '✓ Subscribed' : 'Subscribe'),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildVendorsTab() {
    return Column(
      children: _vendors.map((v) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: Text(v['img'], style: const TextStyle(fontSize: 26)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(v['name'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                          Text('${v['type']} · ⭐ ${v['rating']}', style: TextStyle(fontSize: 12, color: AppColors.sub)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            Text('ETA', style: TextStyle(fontSize: 10, color: AppColors.sub)),
                            Text(v['eta'], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: AppColors.bg, borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            Text('Price', style: TextStyle(fontSize: 10, color: AppColors.sub)),
                            Text(v['price'], style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.green)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )).toList(),
    );
  }

  Widget _buildDispatchedView() {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                color: const Color(0xFFE8F0E8),
                alignment: Alignment.center,
                child: Text('🚑', style: TextStyle(fontSize: 48), textDirection: TextDirection.ltr),
              ),
              Positioned(
                top: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'ETA: ${_ambEta.ceil()} min',
                          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -4))],
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
              ),
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(color: AppColors.blueLight, borderRadius: BorderRadius.circular(50)),
                    alignment: Alignment.center,
                    child: const Text('👨‍⚕️', style: TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Isaac Ansah', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                        Text('Paramedic · Ambex Emergency', style: TextStyle(fontSize: 12, color: AppColors.sub)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.phone_rounded, color: AppColors.green),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '✓ Your medical info & insurance shared with paramedic',
                style: TextStyle(fontSize: 11, color: AppColors.sub),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _cancelDispatch,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: const BorderSide(color: AppColors.danger),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Cancel Request'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.primary : AppColors.border),
          boxShadow: selected ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 8)] : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.sub,
          ),
        ),
      ),
    );
  }
}

class _VendorCard extends StatelessWidget {
  final String name;
  final String type;
  final String eta;
  final String price;
  final String img;
  final double rating;

  const _VendorCard({
    required this.name,
    required this.type,
    required this.eta,
    required this.price,
    required this.img,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.dangerLight,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(img, style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                Text('$type · ETA: $eta', style: TextStyle(fontSize: 12, color: AppColors.sub)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.green)),
              Text('⭐ $rating', style: TextStyle(fontSize: 10, color: AppColors.gold)),
            ],
          ),
        ],
      ),
    );
  }
}

