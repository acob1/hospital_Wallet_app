import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:health_wallet_app/app_theme.dart';

class DoctorScheduleScreen extends StatefulWidget {
  const DoctorScheduleScreen({super.key});

  @override
  State<DoctorScheduleScreen> createState() => _DoctorScheduleScreenState();
}

class _DoctorScheduleScreenState extends State<DoctorScheduleScreen> {
  int _selectedDay = 4; // Friday selected by default
  bool _holidayMode = false;

  final _days = const [
    ('Mon', '17'),
    ('Tue', '18'),
    ('Wed', '19'),
    ('Thu', '20'),
    ('Fri', '21'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Dark navy header
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 12,
            bottom: 16,
          ),
          decoration: const BoxDecoration(
            color: AppColors.primaryDark,
          ),
          child: Center(
            child: Text(
              'Time Management',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // Title + month
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Time Management',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.text,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: AppColors.border, width: 1.5),
                      ),
                      child: Text(
                        'February 2026',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.sub,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Day selector row
                Row(
                  children: List.generate(_days.length, (i) {
                    final selected = _selectedDay == i;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedDay = i),
                        child: Container(
                          margin: EdgeInsets.only(right: i < 4 ? 8 : 0),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primaryDark
                                : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: selected
                                ? null
                                : Border.all(
                                    color: AppColors.border, width: 1),
                          ),
                          child: Column(
                            children: [
                              Text(
                                _days[i].$1,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: selected
                                      ? Colors.white.withValues(alpha: 0.7)
                                      : AppColors.sub,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _days[i].$2,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: selected
                                      ? Colors.white
                                      : AppColors.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                // Not Available label
                Text(
                  'At Not Available',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.green,
                  ),
                ),
                const SizedBox(height: 8),
                // Holiday Mode toggle
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Holiday Mode',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      Switch(
                        value: _holidayMode,
                        onChanged: (v) => setState(() => _holidayMode = v),
                        activeTrackColor: AppColors.green,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Hospital Time Schedule
                Text(
                  'Hospital Time Schedule',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 16),
                // Open time / Close time
                _buildTimeRow('Open time', '09:30', 'AM', 'Close time',
                    '12:30', 'PM'),
                const SizedBox(height: 16),
                // Break In / Break Out
                _buildTimeRow(
                    'Break In', '09:30', 'AM', 'Break Out', '12:30', 'PM'),
                const SizedBox(height: 16),
                // Service Time
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Service Time',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.green,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              _buildTimeBox('00:15'),
                              const SizedBox(width: 8),
                              _buildTimeBox('Min'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                  ],
                ),
                const SizedBox(height: 28),
                // Upload Time button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryDark,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Upload Time',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeRow(String leftLabel, String leftTime, String leftPeriod,
      String rightLabel, String rightTime, String rightPeriod) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                leftLabel,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.green,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  _buildTimeBox(leftTime),
                  const SizedBox(width: 8),
                  _buildTimeBox(leftPeriod),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rightLabel,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.green,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  _buildTimeBox(rightTime),
                  const SizedBox(width: 8),
                  _buildTimeBox(rightPeriod),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeBox(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Text(
        text,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: AppColors.text,
        ),
      ),
    );
  }
}
