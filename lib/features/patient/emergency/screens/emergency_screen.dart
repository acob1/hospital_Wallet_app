import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
      child: Column(
        children: [
          const Text(
            'Emergency ID',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.danger,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Show this to emergency responders',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.sub,
            ),
          ),
          const SizedBox(height: 24),
          _QRPlaceholder(),
          const SizedBox(height: 16),
          Text(
            'SCAN FOR EMERGENCY INFO',
            style: TextStyle(
              fontSize: 9,
              color: AppColors.sub,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          _InfoGrid(),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.phone_rounded, size: 20),
              label: const Text('Call Emergency (112)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QRPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _QRGridPainter(),
      ),
    );
  }
}

class _QRGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cellCount = 9;
    final cellSize = size.width / (cellCount + 2);
    final left = cellSize;
    final top = cellSize;
    final paint = Paint()
      ..color = AppColors.text;
    for (var row = 0; row < cellCount; row++) {
      for (var col = 0; col < cellCount; col++) {
        final isFilled = (row + col) % 3 != 0 && (row * cellCount + col) % 5 != 0;
        if (isFilled) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(
                left + col * cellSize,
                top + row * cellSize,
                cellSize * 0.85,
                cellSize * 0.85,
              ),
              const Radius.circular(2),
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _InfoGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [
      ('🩸', 'Blood Type', profileData['bloodType']!, AppColors.dangerLight),
      ('🧬', 'Genotype', profileData['genotype']!, AppColors.purpleLight),
      ('⚠️', 'Allergies', 'Penicillin, Shellfish, Latex', AppColors.accentLight),
      ('💊', 'Medications', 'Metformin, Amlodipine', AppColors.blueLight),
    ];
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.4,
      children: items
          .map((e) => Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: e.$4,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(e.$1, style: const TextStyle(fontSize: 18)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      e.$2,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.sub,
                      ),
                    ),
                    Text(
                      e.$3,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }
}
