class Doctor {
  final int id;
  final String name;
  final String specialty;
  final String hospital;
  final double rating;
  final int reviews;
  final String image;
  final int patients;
  final int experience;
  final String about;
  final List<String> workingDays;
  final String workingHours;
  final String dist;
  final String eta;
  final String price;
  final String av;
  final bool avail;
  final bool isOnline;

  const Doctor({
    this.id = 0,
    required this.name,
    required this.specialty,
    this.hospital = '',
    required this.rating,
    required this.reviews,
    this.image = '',
    this.patients = 0,
    this.experience = 0,
    this.about = '',
    this.workingDays = const [],
    this.workingHours = '',
    this.dist = '',
    this.eta = '',
    this.price = '',
    this.av = '',
    this.avail = true,
    this.isOnline = true,
  });
}
