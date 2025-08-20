class CategoryModel {
  String id;
  String name;
  String imageName;
  CategoryModel({
    required this.id,
    required this.name,
    required this.imageName,
  });
  static List<CategoryModel> categories = [
    CategoryModel(id: "", name: "Genral", imageName: "genral"),
    CategoryModel(id: "", name: "Business", imageName: "business"),
    CategoryModel(id: "", name: "Business", imageName: "business"),
    CategoryModel(id: "", name: "Business", imageName: "business"),
    CategoryModel(id: "", name: "Business", imageName: "business"),
  ];
}
