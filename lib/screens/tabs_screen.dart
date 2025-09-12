import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:recipe_app/provider/favorite_meals_provider.dart';
import 'package:recipe_app/screens/categories_screen.dart';
import 'package:recipe_app/screens/filters_screen.dart';
import 'package:recipe_app/screens/meals_screen.dart';
import 'package:recipe_app/widget/main_drawer.dart';
import 'package:recipe_app/provider/filter_meals_provider.dart';

const kIntialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarianFree: false,
  Filter.veganFree: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() =>
      _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen>
    with TickerProviderStateMixin {
  int _selectedPageIndex = 0;
  late final AnimationController _controller;
  late final Animation<double> _animation;
  late final Animation<double> _growAnimation;

  void _selectedPage(int index) {
    setState(() {
      _selectedPageIndex = index;
      if (index == 0) {
        _controller.forward(from: 0);
      } else {
        _controller.reset();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    );
    _growAnimation = Tween<double>(
      begin: 0.8,
      end: 1,
    ).animate(_animation);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _setScreen(String identifier) async {
    Navigator.pop(context);
    if (identifier == 'Filters') {
      await Navigator.push<Map<Filter, bool>>(
        context,
        MaterialPageRoute(
          builder: (context) {
            return const FiltersScreen();
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableMeals = ref.watch(filteredMealsProvider);

    Widget avtivePage = CategoriesScreen(
      availableMeals: availableMeals,
    );
    String avtiveTitle = 'Catergories';
    final favoriteMeals = ref.watch(favoriteMealsProvider);
    if (_selectedPageIndex == 1) {
      avtivePage = MealScreen(meals: favoriteMeals);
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
            icon: _selectedPageIndex == 0
                ? SizeTransition(
                    sizeFactor: _growAnimation,
                    axis: Axis.horizontal,
                    child: Icon(Icons.set_meal, size: 30),
                  )
                : Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: _selectedPageIndex == 1
                ? SizeTransition(
                    sizeFactor: _growAnimation,
                    axis: Axis.horizontal,
                    child: Icon(Icons.star, size: 30),
                  )
                : Icon(Icons.star),
            label: 'Favorite',
          ),
        ],
      ),
      body: avtivePage,
    );
  }
}
