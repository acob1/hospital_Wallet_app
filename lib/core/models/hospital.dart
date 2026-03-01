class Hospital {
  final int id;
  final String name;
  final String type;
  final double rating;
  final int rev;
  final String dist;
  final String img;
  final String color;
  final int beds;
  final String? addr;
  final String? phone;
  final String? hours;
  final String? about;
  final List<String>? services;
  final Map<String, String>? fees;
  final String? est;
  final List<String>? accreditation;
  final int? doctorsCount;

  const Hospital({
    required this.id,
    required this.name,
    required this.type,
    required this.rating,
    required this.rev,
    required this.dist,
    required this.img,
    required this.beds,
    this.color = '#1E3A5F',
    this.addr,
    this.phone,
    this.hours,
    this.about,
    this.services,
    this.fees,
    this.est,
    this.accreditation,
    this.doctorsCount,
  });

  bool get isPublic => type.toLowerCase().contains('public') || type.toLowerCase().contains('teaching') || type.toLowerCase().contains('regional');
  bool get isPrivate => type.toLowerCase().contains('private');
  bool get isMilitary => type.toLowerCase().contains('military');
}
