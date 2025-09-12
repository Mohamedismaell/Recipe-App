import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:recipe_app/provider/meals_provider.dart';

enum Filter {
  glutenFree,
  lactoseFree,
  vegetarianFree,
  veganFree,
}

class FilterMealsProvider
    extends StateNotifier<Map<Filter, bool>> {
  FilterMealsProvider()
    : super({
        Filter.glutenFree: false,
        Filter.lactoseFree: false,
        Filter.vegetarianFree: false,
        Filter.veganFree: false,
      });

  void setFilters(Map<Filter, bool> chosenFilter) {
    state = chosenFilter;
  }

  void setFilter(Filter filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filtersProvider =
    StateNotifierProvider<
      FilterMealsProvider,
      Map<Filter, bool>
    >((ref) {
      return FilterMealsProvider();
    });

final filteredMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters = ref.watch(filtersProvider);

  return meals.where((meal) {
    if (!meal.isGlutenFree && //t
        activeFilters[Filter.glutenFree]!) {
      //f
      return false;
    }
    if (!meal.isVegan && //t
        activeFilters[Filter.veganFree]!) {
      //f
      return false;
    }
    if (!meal.isVegetarian && //f
        activeFilters[Filter.vegetarianFree]!) {
      //t
      return false;
    }
    if (!meal.isLactoseFree && //f
        activeFilters[Filter.lactoseFree]!) {
      //t
      return false;
    }
    return true;
  }).toList();
});
