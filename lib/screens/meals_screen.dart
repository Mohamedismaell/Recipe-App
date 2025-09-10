import 'package:flutter/material.dart';
import 'package:recipe_app/models/meal.dart';
import 'package:recipe_app/screens/meal_details_screen.dart';
import 'package:recipe_app/widget/meals_items.dart';

class MealScreen extends StatelessWidget {
  const MealScreen({
    super.key,
    this.title,
    required this.meals,
    required this.onToggleMealFavorite,
  });

  final String? title;
  final List<Meal> meals;
  final void Function(Meal meal) onToggleMealFavorite;
  void _selectedMeal(BuildContext context, Meal meal) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return MealDetailsScreen(
            meal: meal,
            onToggleMealFavorite: (Meal meal) {
              onToggleMealFavorite(meal);
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(context) {
    Widget content = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "There is no meals available right now ",
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface,
                ),
          ),
          Text(
            'Try selecting different category! ',
            style: Theme.of(context).textTheme.bodyLarge!
                .copyWith(
                  color: Theme.of(context).primaryColor,
                ),
          ),
        ],
      ),
    );
    if (meals.isNotEmpty) {
      content = ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return MealsItems(
            meal: meals[index],
            onSelectedMeal: (meal) {
              _selectedMeal(context, meal);
            },
          );
          // return null;
        },
      );
    }
    if (title == null) {
      return content;
    }
    return Scaffold(
      appBar: AppBar(title: Text(title!)),
      body: content,
    );
  }
}
