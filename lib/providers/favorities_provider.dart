import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app/model/meal.dart';

class FavoritiesMealsNotifier extends StateNotifier<List<Meal>>{
  // must return new state every time
  FavoritiesMealsNotifier() : super([]);

  void toggleMealFavoritieState(Meal meal){
    final mealIsFavorite = state.contains(meal);

    if(mealIsFavorite){
      state = state.where((m)=> m.id != meal.id).toList();
    }else {
      state = [...state, meal];
    }  
  }
}

final FavoritiesProvider = StateNotifierProvider<FavoritiesMealsNotifier, List<Meal>>((ref) {
  return FavoritiesMealsNotifier();
});