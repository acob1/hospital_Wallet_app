class InsuranceCo {
  final int id;
  final String name;
  final String tag;
  final double rating;
  final int rev;
  final String img;
  final String color;
  final String type;
  final List<InsurancePlan> plans;

  const InsuranceCo({
    required this.id,
    required this.name,
    required this.tag,
    required this.rating,
    required this.rev,
    required this.img,
    required this.color,
    required this.type,
    required this.plans,
  });
}

class InsurancePlan {
  final String name;
  final String price;
  final String cover;
  final String limit;

  const InsurancePlan({
    required this.name,
    required this.price,
    required this.cover,
    required this.limit,
  });
}
