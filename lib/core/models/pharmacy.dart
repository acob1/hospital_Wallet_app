import 'pharmacy_product.dart';

class Pharmacy {
  final int id;
  final String name;
  final String tag;
  final double rating;
  final int rev;
  final String dist;
  final String img;
  final String color;
  final String addr;
  final String phone;
  final String hours;
  final List<PharmacyProduct> products;

  const Pharmacy({
    required this.id,
    required this.name,
    required this.tag,
    required this.rating,
    required this.rev,
    required this.dist,
    required this.img,
    required this.color,
    required this.addr,
    required this.phone,
    required this.hours,
    required this.products,
  });
}
