import 'package:flutter/material.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/model/meal.dart';
import 'package:meals_app/providers/meals_provider.dart';
import 'package:meals_app/screens/cateogry/categories.dart';
import 'package:meals_app/screens/meal/meals.dart';
import 'package:meals_app/widget/drawer_widget.dart';
import 'package:meals_app/widget/filters_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


const kInitFilters = {
  Filter.gulten: false,
  Filter.vegen: false,
  Filter.lactose: false,
  Filter.vegetarian: false,
};

class TapsScreen extends ConsumerStatefulWidget {
  const TapsScreen({super.key});

  @override
  ConsumerState<TapsScreen> createState() => _TapsScreenState();
}

class _TapsScreenState extends ConsumerState<TapsScreen> {
  int _selectedIndex = 0;
  // here we will left stat up and put the favList
  final List<Meal> _favList = [];
  Map<Filter, bool> _selectedFilters = kInitFilters;

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );
  }

  void _selectedScreen(String filter) async {
    Navigator.pop(context);
    if (filter == 'filters') {
      final results = await Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(
          builder: (context) {
            return FiltersWidget(currentFilters: _selectedFilters);
          },
        ),
      );

      setState(() {
        _selectedFilters = results ?? kInitFilters;
      });
    }
  }

  void _toggleFav(Meal meal) {
    var itemExist = _favList.contains(meal);

    if (itemExist) {
      setState(() {
        _favList.remove(meal);
      });
      _showMessage('Meal is no longer in favorite');
    } else {
      setState(() {
        _favList.add(meal);
      });
      _showMessage('Meal marked as a favorite!');
    }
  }

  void setSelectedIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final meals = ref.watch(mealsProvider);

    final availableMeals = meals.where((meal) {
      if (_selectedFilters[Filter.gulten]! && !meal.isGlutenFree) {
        return false;
      }
      if (_selectedFilters[Filter.lactose]! && !meal.isLactoseFree) {
        return false;
      }
      if (_selectedFilters[Filter.vegen]! && !meal.isVegan) {
        return false;
      }
      if (_selectedFilters[Filter.vegetarian]! && !meal.isVegetarian) {
        return false;
      }
      return true;
    }).toList();

    String title = 'Categories';
    Widget current = Categories(
      toggleFav: _toggleFav,
      availbleMeals: availableMeals,
    );
    if (_selectedIndex == 1) {
      current = Meals(toggleFav: _toggleFav, mealList: _favList);
      title = 'Favorities';
    }
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: current,
      drawer: DrawerWidget(selectedScreen: _selectedScreen),
      bottomNavigationBar: BottomNavigationBar(
        onTap: setSelectedIndex,
        currentIndex: _selectedIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.fastfood),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorities'),
        ],
      ),
    );
  }
}
