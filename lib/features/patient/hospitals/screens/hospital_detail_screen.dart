import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/features/patient/doctors/screens/doctor_detail_screen.dart';

class HospitalDetailScreen extends StatefulWidget {
  final Hospital hospital;

  const HospitalDetailScreen({super.key, required this.hospital});

  @override
  State<HospitalDetailScreen> createState() => _HospitalDetailScreenState();
}

class _HospitalDetailScreenState extends State<HospitalDetailScreen> {
  int _tabIndex = 0; // 0 About, 1 Services, 2 Doctors, 3 Contact

  @override
  Widget build(BuildContext context) {
    final h = widget.hospital;
    final color = Color(int.parse('FF${h.color.substring(1)}', radix: 16));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [color, color.withValues(alpha: 0.85)],
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            icon: const CircleAvatar(
                              backgroundColor: Colors.white24,
                              child: Icon(Icons.arrow_back_rounded, color: Colors.white),
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(h.img, style: const TextStyle(fontSize: 72)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.bg,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      h.name,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      h.type,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: color),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 18, color: AppColors.gold),
                        Text(' ${h.rating} (${h.rev} reviews)', style: TextStyle(fontSize: 13, color: AppColors.sub)),
                        const SizedBox(width: 16),
                        const Icon(Icons.location_on_outlined, size: 18, color: AppColors.sub),
                        Text(' ${h.dist}', style: TextStyle(fontSize: 13, color: AppColors.sub)),
                        if (h.hours != null) ...[
                          const SizedBox(width: 16),
                          const Icon(Icons.schedule_rounded, size: 18, color: AppColors.sub),
                          Text(' ${h.hours!.split('|').first.trim()}', style: TextStyle(fontSize: 13, color: AppColors.sub)),
                        ],
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Stats cards
                    Row(
                      children: [
                        Expanded(child: _StatCard(value: '${h.beds}', label: 'BEDS')),
                        const SizedBox(width: 10),
                        Expanded(child: _StatCard(value: h.est ?? '—', label: 'FOUNDED')),
                        const SizedBox(width: 10),
                        Expanded(child: _StatCard(value: '${h.doctorsCount ?? 0}+', label: 'DOCTORS')),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Tabs (scrollable on narrow screens)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: ['About', 'Services', 'Doctors', 'Contact'].asMap().entries.map((e) {
                          final selected = _tabIndex == e.key;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: GestureDetector(
                              onTap: () => setState(() => _tabIndex = e.key),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: selected ? AppColors.card : Colors.transparent,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: selected ? [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8)] : null,
                                ),
                                child: Text(
                                  e.value,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: selected ? AppColors.text : AppColors.sub,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (_tabIndex == 0) _AboutTab(hospital: h),
                    if (_tabIndex == 1) _ServicesTab(hospital: h),
                    if (_tabIndex == 2) _DoctorsTab(hospital: h),
                    if (_tabIndex == 3) _ContactTab(hospital: h),
                    // Accreditation
                    if (h.accreditation != null && h.accreditation!.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const Text('Accreditation', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.text)),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
                        ),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: h.accreditation!
                              .map((a) => Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: AppColors.greenLight,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.check_circle_rounded, size: 18, color: AppColors.green),
                                        const SizedBox(width: 6),
                                        Text(a, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.green)),
                                      ],
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),
                    ],
                    // Operating Hours
                    const SizedBox(height: 24),
                    const Text('Operating Hours', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.text)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (h.hours != null) ...[
                            Row(
                              children: [
                                const Icon(Icons.emergency_rounded, size: 20, color: AppColors.danger),
                                const SizedBox(width: 10),
                                Text(h.hours!.split('|').first.trim(), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                              ],
                            ),
                            if (h.hours!.contains('|')) ...[
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(Icons.schedule_rounded, size: 20, color: AppColors.sub),
                                  const SizedBox(width: 10),
                                  Expanded(child: Text(h.hours!.split('|').skip(1).join(' | ').trim(), style: TextStyle(fontSize: 14, color: AppColors.sub))),
                                ],
                              ),
                            ],
                          ] else
                            Text('—', style: TextStyle(fontSize: 14, color: AppColors.sub)),
                        ],
                      ),
                    ),
                    // Consultation Fees
                    if (h.fees != null && h.fees!.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const Text('Consultation Fees', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.text)),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              color: AppColors.primaryDark,
                              child: Row(
                                children: [
                                  const Expanded(child: Text('SERVICE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white))),
                                  const Text('FEE RANGE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
                                ],
                              ),
                            ),
                            ...h.fees!.entries.map((e) => Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key, style: TextStyle(fontSize: 14, color: AppColors.sub)),
                                      Text(e.value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.green)),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.calendar_today_rounded, size: 20),
                        label: const Text('Books Appointment'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.sub)),
        ],
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  final Hospital hospital;

  const _AboutTab({required this.hospital});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
      ),
      child: Text(
        hospital.about ?? 'No description available.',
        style: TextStyle(fontSize: 14, height: 1.6, color: AppColors.sub),
      ),
    );
  }
}

class _ServicesTab extends StatelessWidget {
  final Hospital hospital;

  const _ServicesTab({required this.hospital});

  @override
  Widget build(BuildContext context) {
    final services = hospital.services ?? [];
    return services.isEmpty
        ? const Padding(padding: EdgeInsets.all(14), child: Text('No services listed.', style: TextStyle(color: AppColors.sub)))
        : Wrap(
            spacing: 8,
            runSpacing: 8,
            children: services.map((s) => Chip(label: Text(s, style: const TextStyle(fontSize: 12)), backgroundColor: AppColors.primaryLight)).toList(),
          );
  }
}

class _DoctorsTab extends StatelessWidget {
  final Hospital hospital;

  const _DoctorsTab({required this.hospital});

  @override
  Widget build(BuildContext context) {
    final doctors = mockDoctors.take(hospital.doctorsCount ?? 3).toList();
    return Column(
      children: doctors.map((d) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: AppColors.primaryLight, child: Text(d.av, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary))),
              title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${d.specialty} · ${d.price}'),
              trailing: FilledButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DoctorDetailScreen(doctor: d))), child: const Text('Book')),
            ),
          )).toList(),
    );
  }
}

class _ContactTab extends StatelessWidget {
  final Hospital hospital;

  const _ContactTab({required this.hospital});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hospital.addr != null) _ContactRow(Icons.location_on_outlined, hospital.addr!),
          if (hospital.phone != null) _ContactRow(Icons.phone_rounded, hospital.phone!),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.sub),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14, color: AppColors.sub))),
        ],
      ),
    );
  }
}
