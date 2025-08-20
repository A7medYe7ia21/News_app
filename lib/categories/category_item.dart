import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';

class CategoryItem extends StatelessWidget {
  CategoryModel category;
  CategoryItem(this.category);
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(24),
      child: Image.asset(
        "assets/${category.imageName}.png",
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.25,
        fit: BoxFit.fill,
      ),
    );
  }
}
