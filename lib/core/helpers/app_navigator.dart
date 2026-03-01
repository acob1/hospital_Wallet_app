import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/shell/main_shell.dart';
import 'package:health_wallet_app/features/patient/wallet/screens/wallet_screen.dart';
import 'package:health_wallet_app/features/chat/screens/chat_screen.dart';
import 'package:health_wallet_app/features/patient/emergency/screens/emergency_screen.dart';
import 'package:health_wallet_app/features/patient/emergency/screens/emergency_settings_screen.dart';
import 'package:health_wallet_app/features/patient/appointments/screens/appointments_screen.dart';
import 'package:health_wallet_app/features/patient/appointments/screens/follow_up_screen.dart';
import 'package:health_wallet_app/features/patient/prescriptions/screens/prescriptions_screen.dart';
import 'package:health_wallet_app/features/patient/insurance/screens/insurance_screen.dart';
import 'package:health_wallet_app/features/patient/health_store/screens/health_store_screen.dart';
import 'package:health_wallet_app/features/patient/health_professionals/screens/health_professionals_screen.dart';
import 'package:health_wallet_app/features/patient/telehealth/screens/telehealth_screen.dart';
import 'package:health_wallet_app/features/patient/ambulance/screens/ambulance_screen.dart';
import 'package:health_wallet_app/features/patient/payment/screens/payment_screen.dart';
import 'package:health_wallet_app/features/notifications/screens/notification_settings_screen.dart';
import 'package:health_wallet_app/features/settings/screens/med_adherence_screen.dart';
import 'package:health_wallet_app/features/settings/screens/reminders_screen.dart';
import 'package:health_wallet_app/features/settings/screens/referral_screen.dart';
import 'package:health_wallet_app/features/settings/screens/language_screen.dart';
import 'package:health_wallet_app/features/patient/wallet/screens/health_records_screen.dart';
import 'package:health_wallet_app/features/patient/wallet/screens/vitals_tracker_screen.dart';
import 'package:health_wallet_app/features/patient/wallet/screens/insurance_claims_screen.dart';
import 'package:health_wallet_app/features/profile/screens/profile_screen.dart';

class AppNavigator {
  AppNavigator._();

  static Widget _page(String title, Widget body) {
    return Builder(
      builder: (context) => Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(title),
        ),
        body: body,
      ),
    );
  }

  static void switchToTab(BuildContext context, int index) {
    Navigator.popUntil(context, (route) => route.isFirst);
    context.findAncestorStateOfType<MainShellState>()?.switchTab(index);
  }

  static void navigateByKey(BuildContext context, String key) {
    const tabKeys = {
      'home': 0,
      'hospitals': 1,
      'pharmacy': 2,
      'medclips': 3,
    };

    if (tabKeys.containsKey(key)) {
      switchToTab(context, tabKeys[key]!);
      return;
    }

    Widget? screen;
    switch (key) {
      case 'profile':
        screen = _page('Profile', const ProfileScreen());
        break;
      case 'wallet':
        screen = _page('Health Wallet', const WalletScreen());
        break;
      case 'vitals':
        screen = const VitalsTrackerScreen();
        break;
      case 'health-records':
        screen = const HealthRecordsScreen();
        break;
      case 'insurance-claims':
        screen = const InsuranceClaimsScreen();
        break;
      case 'chat':
        screen = const ChatScreen();
        break;
      case 'emergency':
        screen = _page('Emergency ID', const EmergencyScreen());
        break;
      case 'emergency-settings':
        screen = const EmergencySettingsScreen();
        break;
      case 'appointments':
        screen = const AppointmentsScreen();
        break;
      case 'follow-up':
        screen = const FollowUpScreen();
        break;
      case 'prescriptions':
        screen = _page('My Prescriptions', const PrescriptionsScreen());
        break;
      case 'insurance':
        screen = _page('Health Insurance', const InsuranceScreen());
        break;
      case 'health-store':
        screen = _page('Health Equipment Store', const HealthStoreScreen());
        break;
      case 'health-pros':
        screen = _page('Health Professionals', const HealthProfessionalsScreen());
        break;
      case 'telehealth':
        screen = const TelehealthScreen();
        break;
      case 'ambulance':
        screen = _page('Ambulance', const AmbulanceScreen());
        break;
      case 'payment':
        screen = _page('Payment', const PaymentScreen());
        break;
      case 'notification-settings':
        screen = const NotificationSettingsScreen();
        break;
      case 'med-adherence':
        screen = _page('AI Adherence Insights', const MedAdherenceScreen());
        break;
      case 'reminders':
        screen = _page('Medication Reminders', const RemindersScreen());
        break;
      case 'referral':
        screen = _page('Refer & Earn', const ReferralScreen());
        break;
      case 'language':
        screen = _page('Language', const LanguageScreen());
        break;
      default:
        return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => screen!));
  }
}
