import 'package:flutter/material.dart';
import 'package:recipe_app/models/category.dart';

class CategoryGridItems extends StatelessWidget {
  const CategoryGridItems({
    super.key,
    required this.category,
    required this.onSelectedCategory,
  });

  final void Function() onSelectedCategory;
  final Category category;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onSelectedCategory();
      },
      splashColor: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              category.color.withOpacity(0.55),
              category.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 12.0),
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  category.title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
