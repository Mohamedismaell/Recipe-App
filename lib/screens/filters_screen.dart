import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:recipe_app/provider/filter_meals_provider.dart';

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filtersProvider);
    Widget filtersOptions(
      String title,
      String subtitle,
      bool value,
      void Function(bool) onChanged,
    ) {
      return SwitchListTile(
        value: value,
        onChanged: onChanged,

        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge!
              .copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface,
              ),
        ),
        subtitle: Text(
          subtitle,
          style: Theme.of(context).textTheme.labelMedium!
              .copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface,
              ),
        ),
        activeColor: Theme.of(
          context,
        ).colorScheme.onSurface,
        contentPadding: EdgeInsets.only(
          left: 34,
          right: 22,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Your Filterrs")),

      body: Column(
        children: [
          filtersOptions(
            'Gluten-Free',
            'Only include gluten-free meals',
            activeFilters[Filter.glutenFree]!,
            (newValue) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.glutenFree, newValue);
            },
          ),
          filtersOptions(
            'lactose-Free',
            'Only include lactose-free meals',
            activeFilters[Filter.lactoseFree]!,
            (newValue) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.lactoseFree, newValue);
            },
          ),
          filtersOptions(
            'vegetarian-Free',
            'Only include vegetarian-free meals',
            activeFilters[Filter.vegetarianFree]!,
            (newValue) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(
                    Filter.vegetarianFree,
                    newValue,
                  );
            },
          ),
          filtersOptions(
            'vegan-Free',
            'Only include vegan-free meals',
            activeFilters[Filter.veganFree]!,
            (newValue) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.veganFree, newValue);
            },
          ),
        ],
      ),
    );
  }
}
