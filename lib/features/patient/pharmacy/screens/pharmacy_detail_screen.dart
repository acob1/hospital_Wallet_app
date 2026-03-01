import 'package:flutter/material.dart';
import 'package:health_wallet_app/app_theme.dart';
import 'package:health_wallet_app/core/data/mock_data.dart';
import 'package:health_wallet_app/features/patient/pharmacy/screens/product_detail_screen.dart';

class PharmacyDetailScreen extends StatelessWidget {
  final Pharmacy pharmacy;

  const PharmacyDetailScreen({super.key, required this.pharmacy});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)), title: const Text('Pharmacy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Color(int.parse('FF${pharmacy.color.substring(1)}', radix: 16)),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          alignment: Alignment.center,
                          child: Text(pharmacy.img, style: const TextStyle(fontSize: 32)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(pharmacy.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.text)),
                              Text(pharmacy.tag, style: const TextStyle(fontSize: 13, color: AppColors.sub)),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded, size: 14, color: AppColors.gold),
                                  Text(' ${pharmacy.rating} · ${pharmacy.addr}', style: const TextStyle(fontSize: 12, color: AppColors.sub), maxLines: 1, overflow: TextOverflow.ellipsis),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('${pharmacy.phone} · ${pharmacy.hours}', style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Products', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 12),
            ...pharmacy.products.map((pr) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(
                          productName: pr.name,
                          productImg: pr.img,
                          productCat: pr.cat,
                          productPrice: pr.price,
                          productStock: pr.stock,
                          vendorName: pharmacy.name,
                        )));
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Text(pr.img, style: const TextStyle(fontSize: 28)),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(pr.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
                                  Text(pr.cat, style: const TextStyle(fontSize: 12, color: AppColors.sub)),
                                ],
                              ),
                            ),
                            Text(pr.price, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.green)),
                            if (!pr.stock) Container(margin: const EdgeInsets.only(left: 8), padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.dangerLight, borderRadius: BorderRadius.circular(8)), child: const Text('Out of stock', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.danger))),
                          ],
                        ),
                      ),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
