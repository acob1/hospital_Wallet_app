import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/providers/app_state_provider.dart';
import 'package:health_wallet_app/core/widgets/notification_popup.dart';
import 'package:health_wallet_app/features/patient/home/screens/home_screen.dart';
import 'package:health_wallet_app/features/patient/hospitals/screens/hospitals_screen.dart';
import 'package:health_wallet_app/features/patient/pharmacy/screens/pharmacy_screen.dart';
import 'package:health_wallet_app/features/patient/med_clips/screens/med_clips_screen.dart';
import 'package:health_wallet_app/features/profile/screens/profile_screen.dart';
import 'package:health_wallet_app/features/settings/screens/language_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_home/screens/doctor_home_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_lookup/screens/doctor_lookup_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_schedule/screens/doctor_schedule_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_messages/screens/doctor_messages_screen.dart';
import 'package:health_wallet_app/features/doctor/doctor_profile/screens/doctor_profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  MainShellState createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;

  void switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  String _appBarTitle() {
    switch (_currentIndex) {
      case 1:
        return 'Hospitals & Facilities';
      case 2:
        return 'Pharmacy';
      case 3:
        return 'Med Clips';
      default:
        return 'MediGuard';
    }
  }

  String _appBarSubtitle() {
    final isPatient = context.read<AppStateProvider>().isPatientMode;
    if (!isPatient) return 'Doctor Portal';
    if (_currentIndex == 0) return 'Your Health, Protected';
    return '';
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.bg,
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      titleSpacing: 0,
      centerTitle: false,
      title: Row(
        children: [
          const AppLogo(),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _appBarTitle(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                _appBarSubtitle(),
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.sub,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.language_rounded),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Scaffold(
                backgroundColor: AppColors.bg,
                appBar: AppBar(
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                  title: const Text('Language'),
                ),
                body: const LanguageScreen(),
              ),
            ),
          ),
          tooltip: 'Language',
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () => showNotificationPopup(context),
              tooltip: 'Notifications',
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.danger,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDrawer() {
    const items = [
      (0, Icons.home_rounded, 'Home'),
      (1, Icons.local_hospital_rounded, 'Hospitals'),
      (2, Icons.medication_rounded, 'Pharmacy'),
      (3, Icons.video_library_rounded, 'Med Clips'),
      (4, Icons.person_rounded, 'Profile'),
    ];

    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Row(
                children: [
                  const AppLogo(),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'MediGuard',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.text,
                          letterSpacing: -0.3,
                        ),
                      ),
                      Text(
                        'Your Health, Protected',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.sub,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 8),
            ...items.map((e) {
              final isActive = _currentIndex == e.$1;
              return ListTile(
                leading: Icon(
                  e.$2,
                  color: isActive ? AppColors.primary : AppColors.sub,
                ),
                title: Text(
                  e.$3,
                  style: TextStyle(
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive ? AppColors.primary : AppColors.text,
                  ),
                ),
                selected: isActive,
                selectedTileColor: AppColors.primary.withValues(alpha: 0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                onTap: () {
                  Navigator.pop(context);
                  switchTab(e.$1);
                },
              );
            }),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.language_rounded, color: AppColors.sub),
              title: const Text(
                'Language',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Scaffold(
                      backgroundColor: AppColors.bg,
                      appBar: AppBar(
                        leading: IconButton(
                          icon: const Icon(Icons.arrow_back_rounded),
                          onPressed: () => Navigator.pop(context),
                        ),
                        title: const Text('Language'),
                      ),
                      body: const LanguageScreen(),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // Doctor mode tab labels
  static const _doctorTabs = [
    (Icons.home_rounded, 'Home'),
    (Icons.search_rounded, 'Lookup'),
    (Icons.calendar_month_rounded, 'Schedule'),
    (Icons.chat_bubble_outline_rounded, 'Chat'),
    (Icons.person_rounded, 'Profile'),
  ];

  // Patient mode tab labels
  static const _patientTabs = [
    (Icons.home_rounded, 'Home'),
    (Icons.local_hospital_rounded, 'Hospitals'),
    (Icons.medication_rounded, 'Pharmacy'),
    (Icons.video_library_rounded, 'Med Clips'),
    (Icons.person_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final isPatient = appState.isPatientMode;
    final tabs = isPatient ? _patientTabs : _doctorTabs;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.bg,
      drawer: isPatient ? _buildDrawer() : null,
      body: SafeArea(
        child: Column(
          children: [
            if (isPatient) _buildAppBar(),
            Expanded(
              child: isPatient
                  ? IndexedStack(
                      index: _currentIndex,
                      children: [
                        const HomeScreen(),
                        const HospitalsScreen(),
                        const PharmacyScreen(),
                        MedClipsScreen(isVisible: _currentIndex == 3),
                        const ProfileScreen(),
                      ],
                    )
                  : IndexedStack(
                      index: _currentIndex,
                      children: const [
                        DoctorHomeScreen(),
                        DoctorLookupScreen(),
                        DoctorScheduleScreen(),
                        DoctorMessagesScreen(),
                        DoctorProfileScreen(),
                      ],
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: isPatient
          ? null
          : Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(tabs.length, (i) {
                      final active = _currentIndex == i;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => switchTab(i),
                          behavior: HitTestBehavior.opaque,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                tabs[i].$1,
                                size: 24,
                                color: active
                                    ? AppColors.primary
                                    : AppColors.sub,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                tabs[i].$2,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: active
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: active
                                      ? AppColors.primary
                                      : AppColors.sub,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
    );
  }
}

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Text(
            'M',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          Positioned(
            left: 11,
            top: 8,
            bottom: 8,
            child: Container(
              width: 1.5,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
