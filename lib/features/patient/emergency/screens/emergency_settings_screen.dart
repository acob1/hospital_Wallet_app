import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/features/patient/emergency/screens/emergency_screen.dart';

class EmergencySettingsScreen extends StatelessWidget {
  const EmergencySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Blood Type', 'Show your blood type (O+)', true),
      ('Genotype', 'Show genotype (AA)', true),
      ('Allergies', 'Show all allergies & severity', true),
      ('Medical Conditions', 'Show active conditions', true),
      ('Current Medications', 'Show current prescriptions', true),
      ('Emergency Contacts', 'Show emergency contact numbers', true),
      ('Recent Medical History', 'Show last 2 doctor visit notes', true),
      ('Insurance', 'Show all active insurance', true),
    ];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: const Text('Emergency ID Settings'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryDark], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
        ),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose what health information to display on your Emergency ID. Responders who scan your QR code will see only the fields you enable.',
              style: TextStyle(fontSize: 13, color: AppColors.sub, height: 1.5),
            ),
            const SizedBox(height: 20),
            ...items.map((e) => SwitchListTile(
                  title: Text(e.$1, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.text)),
                  subtitle: Text(e.$2, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                  value: e.$3,
                  onChanged: (_) {},
                )),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(14)),
              child: const Row(
                children: [
                  Text('🔒', style: TextStyle(fontSize: 20)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Your data is encrypted. Only emergency responders with your QR code can access your Emergency ID.',
                      style: TextStyle(fontSize: 12, color: AppColors.green, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(
                  backgroundColor: AppColors.bg,
                  appBar: AppBar(
                    leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
                    title: const Text('Emergency ID'),
                  ),
                  body: const EmergencyScreen(),
                ))),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Preview Emergency ID'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
