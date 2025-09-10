import 'package:flutter/material.dart';
import 'package:recipe_app/data/dummy_data.dart';
import 'package:recipe_app/models/meal.dart';
import 'package:recipe_app/screens/categories_screen.dart';
import 'package:recipe_app/screens/filters_screen.dart';
import 'package:recipe_app/screens/meals_screen.dart';
import 'package:recipe_app/widget/main_drawer.dart';

const kIntialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarianFree: false,
  Filter.veganFree: false,
};

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;
  final List<Meal> favoriteMeals = [];

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _toogleMealFavoriteStatus(Meal meal) {
    final isExiting = favoriteMeals.contains(meal);

    if (isExiting) {
      setState(() {
        favoriteMeals.remove(meal);
      });
      _showInfoMessage('This meal is no longer favorite');
    } else {
      setState(() {
        favoriteMeals.add(meal);
      });
      _showInfoMessage('This meal is favorite');
    }
  }

  void _selectedPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  Map<Filter, bool> _selectedFilters = kIntialFilters;

  Future<void> _setScreen(String identifier) async {
    Navigator.pop(context);
    if (identifier == 'Filters') {
      final result =
          await Navigator.push<Map<Filter, bool>>(
            context,
            MaterialPageRoute(
              builder: (context) {
                return FiltersScreen(
                  currentFilter: _selectedFilters,
                );
              },
            ),
          );

      setState(() {
        _selectedFilters = result ?? kIntialFilters;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableMeals = dummyMeals.where((meal) {
      if (!meal.isGlutenFree && //t
          _selectedFilters[Filter.glutenFree]!) {
        //f
        return false;
      }
      if (!meal.isVegan && //t
          _selectedFilters[Filter.veganFree]!) {
        //f
        return false;
      }
      if (!meal.isVegetarian && //f
          _selectedFilters[Filter.vegetarianFree]!) {
        //t
        return false;
      }
      if (!meal.isLactoseFree && //f
          _selectedFilters[Filter.lactoseFree]!) {
        //t
        return false;
      }
      return true;
    }).toList();
    Widget avtivePage = CategoriesScreen(
      onToggleMealFavorite: (Meal meal) {
        _toogleMealFavoriteStatus(meal);
      },
      availableMeals: availableMeals,
    );
    String avtiveTitle = 'Catergories';
    if (_selectedPageIndex == 1) {
      avtivePage = MealScreen(
        meals: favoriteMeals,
        onToggleMealFavorite: _toogleMealFavoriteStatus,
      );
      avtiveTitle = 'Favorite';
    }
    return Scaffold(
      appBar: AppBar(title: Text(avtiveTitle)),
      drawer: MainDrawer(onSelectedScreen: _setScreen),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          _selectedPage(index);
        },
        currentIndex: _selectedPageIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Filters',
          ),
        ],
      ),
      body: avtivePage,
    );
  }
}
