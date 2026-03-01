import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';

class _AppointmentData {
  final String initials;
  final String name;
  final String specialty;
  final String qualifications;
  final String type; // 'At Clinic' or 'Video Call'
  final String date;
  final String time;
  final String appointmentId;
  final bool isCancelled;
  final String? cancelReason;

  const _AppointmentData({
    required this.initials,
    required this.name,
    required this.specialty,
    required this.qualifications,
    required this.type,
    required this.date,
    required this.time,
    required this.appointmentId,
    this.isCancelled = false,
    this.cancelReason,
  });
}

const _pendingAppointments = [
  _AppointmentData(
    initials: 'AM',
    name: 'Dr. Ama Mensah',
    specialty: 'General Practitioner',
    qualifications: 'MD, MPH',
    type: 'At Clinic',
    date: '14 Feb 2026',
    time: '10:00 AM',
    appointmentId: 'MG295837',
  ),
  _AppointmentData(
    initials: 'KA',
    name: 'Dr. Kwame Asante',
    specialty: 'Cardiologist',
    qualifications: 'MBBS, Cardiology',
    type: 'Video Call',
    date: '14 Feb 2026',
    time: '11:30 AM',
    appointmentId: 'MG659118',
  ),
  _AppointmentData(
    initials: 'AF',
    name: 'Dr. Abena Frimpong',
    specialty: 'Gynecologist',
    qualifications: 'MD, OB-GYN',
    type: 'At Clinic',
    date: '16 Feb 2026',
    time: '09:15 AM',
    appointmentId: 'MG442901',
  ),
];

const _cancelledAppointments = [
  _AppointmentData(
    initials: 'EB',
    name: 'Dr. Efua Boateng',
    specialty: 'Pediatrician',
    qualifications: 'MD, Pediatrics',
    type: 'At Clinic',
    date: '10 Feb 2026',
    time: '02:00 PM',
    appointmentId: 'MG118273',
    isCancelled: true,
    cancelReason: 'Schedule conflict',
  ),
];

class ViewAppointmentsScreen extends StatefulWidget {
  const ViewAppointmentsScreen({super.key});

  @override
  State<ViewAppointmentsScreen> createState() => _ViewAppointmentsScreenState();
}

class _ViewAppointmentsScreenState extends State<ViewAppointmentsScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          'My Appointments',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.text,
          ),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              // Row(
              //   children: [
              //     Container(
              //       width: 52,
              //       height: 52,
              //       decoration: BoxDecoration(
              //         color: AppColors.primaryLight,
              //         shape: BoxShape.circle,
              //       ),
              //       alignment: Alignment.center,
              //       child: Text(
              //         profileData['name']!.split(' ').map((w) => w[0]).take(2).join(),
              //         style: const TextStyle(
              //           fontSize: 18,
              //           fontWeight: FontWeight.w800,
              //           color: AppColors.primary,
              //         ),
              //       ),
              //     ),
              //     const SizedBox(width: 12),
              //     Expanded(
              //       child: Column(
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           Text(
              //             'Hello, ${profileData['name']}',
              //             style: const TextStyle(
              //               fontSize: 20,
              //               fontWeight: FontWeight.w800,
              //               color: AppColors.text,
              //             ),
              //           ),
              //           Text(
              //             'How are you feeling today?',
              //             style: TextStyle(fontSize: 14, color: AppColors.sub),
              //           ),
              //         ],
              //       ),
              //     ),
              //     GestureDetector(
              //       onTap: () => Navigator.pop(context),
              //       child: Container(
              //         width: 44,
              //         height: 44,
              //         decoration: BoxDecoration(
              //           color: AppColors.card,
              //           borderRadius: BorderRadius.circular(14),
              //           border: Border.all(color: AppColors.border),
              //         ),
              //         alignment: Alignment.center,
              //         child: Stack(
              //           clipBehavior: Clip.none,
              //           children: [
              //             const Icon(Icons.notifications_outlined, size: 24, color: AppColors.text),
              //             Positioned(
              //               right: -2,
              //               top: -2,
              //               child: Container(
              //                 width: 8,
              //                 height: 8,
              //                 decoration: const BoxDecoration(
              //                   color: AppColors.danger,
              //                   shape: BoxShape.circle,
              //                 ),
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              const SizedBox(height: 16),
              // Tab bar
              Row(
                children: [
                  _buildTab('Pending Appointment', 0),
                  const SizedBox(width: 10),
                  _buildTab('Cancelled', 1),
                ],
              ),
              const SizedBox(height: 20),
              // Content
              if (_tabIndex == 0)
                ..._pendingAppointments.map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _AppointmentCard(appointment: a),
                  ),
                )
              else
                ..._cancelledAppointments.map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _AppointmentCard(appointment: a),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _tabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _tabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryDark : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? AppColors.primaryDark : AppColors.border,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : AppColors.sub,
          ),
        ),
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final _AppointmentData appointment;

  const _AppointmentCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    final borderColor = appointment.isCancelled
        ? AppColors.danger
        : AppColors.primary;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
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
                color: borderColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Doctor info row
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            appointment.initials,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                appointment.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                appointment.specialty,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.sub,
                                ),
                              ),
                              Text(
                                appointment.qualifications,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.sub,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.greenLight,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  appointment.type,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.green,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Date, time, ID row
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 16,
                          color: AppColors.sub,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          appointment.date,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.access_time_rounded,
                          size: 16,
                          color: AppColors.sub,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          appointment.time,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '\ud83c\udf9f\ufe0f',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          appointment.appointmentId,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    ),
                    // Cancel reason or action buttons
                    if (appointment.isCancelled &&
                        appointment.cancelReason != null) ...[
                      const SizedBox(height: 14),
                      Text(
                        'Reason: ${appointment.cancelReason}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                    if (!appointment.isCancelled) ...[
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.dangerLight,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'Cancel Appointment',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.danger,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {},
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryDark,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: AppColors.primaryDark,
                                    width: 2,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: const Text(
                                  'Re-Schedule',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
