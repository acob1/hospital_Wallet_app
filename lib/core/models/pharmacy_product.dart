class PharmacyProduct {
  final int id;
  final String name;
  final String cat;
  final String price;
  final String img;
  final bool stock;

  const PharmacyProduct({
    required this.id,
    required this.name,
    required this.cat,
    required this.price,
    required this.img,
    this.stock = true,
  });
}
