import 'package:flutter/material.dart';
import 'package:tryiak/app_theme.dart';
import 'package:tryiak/medicine_item.dart';
import 'package:tryiak/medicine_model.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryName;

  const CategoryScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // ✅ الأدوية اللي هتتعرض
    final List<MedicineModel> medicines = [
      MedicineModel(name: "Panadol", imagePath: "assets/med1.png", price: 5.5),
      MedicineModel(name: "Brufen", imagePath: "assets/med1.png", price: 6.0),
      MedicineModel(name: "Voltaren", imagePath: "assets/med1.png", price: 7.2),
      MedicineModel(name: "Adol", imagePath: "assets/med1.png", price: 4.9),
      MedicineModel(name: "Cataflam", imagePath: "assets/med1.png", price: 6.5),
      MedicineModel(
        name: "Augmentin",
        imagePath: "assets/med1.png",
        price: 8.0,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: medicines.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final medicine = medicines[index];
            return MedicineItem(
              name: medicine.name,
              imagePath: medicine.imagePath,
              price: medicine.price,
              onTap: () {},
            );
          },
        ),
      ),
    );
  }
}
