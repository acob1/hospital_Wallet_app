import 'doctor.dart';

class HpCategory {
  final String name;
  final String icon;
  final String color;
  final String bg;
  final List<Doctor> pros;

  const HpCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.bg,
    required this.pros,
  });
}
