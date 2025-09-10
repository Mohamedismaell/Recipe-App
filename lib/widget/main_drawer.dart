import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({
    super.key,
    required this.onSelectedScreen,
  });

  final void Function(String identifier) onSelectedScreen;
  @override
  Widget build(BuildContext context) {
    Widget drawerItems(
      IconData icon,
      String title,
      String screen,
    ) {
      return ListTile(
        leading: Icon(
          icon,
          size: 24,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleSmall!
              .copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface,
                fontSize: 24,
              ),
        ),
        onTap: () {
          onSelectedScreen(screen);
        },
      );
    }

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  Theme.of(
                    context,
                  ).colorScheme.primaryContainer
                  // ignore: deprecated_member_use
                  .withOpacity(0.8),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood,
                  size: 44,
                  color: Theme.of(
                    context,
                  ).colorScheme.primary,
                ),
                SizedBox(width: 16),
                Text(
                  "Cooking Up! ",
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.secondary,
                      ),
                ),
              ],
            ),
          ),
          drawerItems(Icons.restaurant, 'Meal', 'Meal'),
          drawerItems(Icons.settings, 'Filters', 'Filters'),
        ],
      ),
    );
  }
}
