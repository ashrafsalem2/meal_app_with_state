import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/model/Category.dart';
import 'package:meals_app/model/meal.dart';
import 'package:meals_app/widget/category_item_widget.dart';
import 'package:meals_app/screens/meal/meals.dart';

class Categories extends StatelessWidget {
  const Categories({
    super.key,
    required this.toggleFav,
    required this.availbleMeals,
  });

  final void Function(Meal meal) toggleFav;

  final List<Meal> availbleMeals;

  void selectCategory(BuildContext context, Category category) {
    final meals = availbleMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return Meals(
            title: category.title,
            mealList: meals,
            toggleFav: toggleFav,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
        ),
        children: [
          //availableCategories.map((category) => CategoryItemWidget(category: category)).toList(),
          for (final category in availableCategories)
            CategoryItemWidget(
              category: category,
              selectedCat: () {
                return selectCategory(context, category);
              },
            ),
        ],
      ),
    );
  }
}
