import 'package:flutter_riverpod/legacy.dart';
import 'package:recipe_app/models/meal.dart';

class FavoriteMealsProvider
    extends StateNotifier<List<Meal>> {
  FavoriteMealsProvider() : super([]);
  bool toggleMealFavorite(Meal meal) {
    final mealsFavorite = state.contains(meal);

    if (mealsFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealsProvider =
    StateNotifierProvider<
      FavoriteMealsProvider,
      List<Meal>
    >((ref) {
      return FavoriteMealsProvider();
    });
