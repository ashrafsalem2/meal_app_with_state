import 'package:flutter/material.dart';
import 'package:meals_app/model/meal.dart';
import 'package:meals_app/screens/meal/meal_details/meal_details.dart';
import 'package:meals_app/widget/meal_list_item.dart';

class Meals extends StatelessWidget {
  const Meals({
    super.key,
    this.title,
    required this.mealList,
    required this.toggleFav,
  });

  final String? title;
  final List<Meal> mealList;
  final void Function(Meal meal) toggleFav;
  void _displayMealDetails(BuildContext context, Meal meal) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => MealDetails(meal: meal, toggleFav: toggleFav),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget displayInfo = ListView.builder(
      itemCount: mealList.length,
      itemBuilder: (context, index) {
        return MealListItem(
          meal: mealList[index],
          mealDetails: () {
            return _displayMealDetails(context, mealList[index]);
          },
        );
      },
    );
    if (mealList.isEmpty) {
      displayInfo = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No Meals Avaiable in this Category',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
            SizedBox(height: 10),
            Text(
              'Please Choose another category to display other foods',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }
    if (title == null) {
      return displayInfo;
    }

    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: displayInfo,
    );
  }
}
