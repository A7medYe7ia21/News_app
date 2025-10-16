import 'category_model.dart';
import 'medicine_model.dart';

class DummyData {
  static List<CategoryModel> categories = [
    CategoryModel(name: "Medicien", iconPath: "assets/icons/medcine.svg"),
    CategoryModel(
      name: "Nearest pharmacy",
      iconPath: "assets/icons/nearphar.svg",
    ),
    CategoryModel(name: "Ask", iconPath: "assets/icons/ask.svg"),
  ];

  static List<MedicineModel> medicines = [
    MedicineModel(
      name: "Strepsils Honey&Lemon",
      imagePath: "assets/med1.png",
      price: 99,
    ),
    MedicineModel(
      name: "Strepsils Sugar free",
      imagePath: "assets/med1.png",
      price: 99,
    ),
    MedicineModel(name: "Panadol day", imagePath: "assets/med1.png", price: 59),
    MedicineModel(name: "Doliprane", imagePath: "assets/med1.png", price: 49),
  ];
}
