class StoreVendor {
  final int id;
  final String name;
  final String tag;
  final double rating;
  final int rev;
  final String img;
  final String color;
  final List<StoreProduct> products;

  const StoreVendor({
    required this.id,
    required this.name,
    required this.tag,
    required this.rating,
    required this.rev,
    required this.img,
    required this.color,
    required this.products,
  });
}

class StoreProduct {
  final String id;
  final String name;
  final String cat;
  final String price;
  final String img;
  final bool stock;
  final String? desc;

  const StoreProduct({
    required this.id,
    required this.name,
    required this.cat,
    required this.price,
    required this.img,
    this.stock = true,
    this.desc,
  });
}
