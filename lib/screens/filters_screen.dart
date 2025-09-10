import 'package:flutter/material.dart';
import 'package:recipe_app/screens/tabs_screen.dart';
import 'package:recipe_app/widget/main_drawer.dart';

enum Filter {
  glutenFree,
  lactoseFree,
  vegetarianFree,
  veganFree,
}

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({
    super.key,
    required this.currentFilter,
  });

  final Map<Filter, bool> currentFilter;
  @override
  State<FiltersScreen> createState() =>
      _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  bool _glutenFreeFilterSet = false;
  bool _lactoseFreeFilterSet = false;
  bool _vegetarianFreeFilterSet = false;
  bool _veganFreeFilterSet = false;

  Widget _filtersOptions(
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
      activeColor: Theme.of(context).colorScheme.onSurface,
      contentPadding: EdgeInsets.only(left: 34, right: 22),
    );
  }

  @override
  void initState() {
    _glutenFreeFilterSet =
        widget.currentFilter[Filter.glutenFree]!;
    _lactoseFreeFilterSet =
        widget.currentFilter[Filter.lactoseFree]!;
    _vegetarianFreeFilterSet =
        widget.currentFilter[Filter.vegetarianFree]!;
    _veganFreeFilterSet =
        widget.currentFilter[Filter.veganFree]!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Your Filterrs")),
      drawer: MainDrawer(
        onSelectedScreen: (identifier) {
          Navigator.pop(context);
          if (identifier == 'Meal') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return TabsScreen();
                },
              ),
            );
          }
        },
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult:
            (bool didPop, dynamic result) {
              if (didPop) return;
              Navigator.of(context).pop({
                Filter.glutenFree: _glutenFreeFilterSet,
                Filter.lactoseFree: _lactoseFreeFilterSet,
                Filter.vegetarianFree:
                    _vegetarianFreeFilterSet,
                Filter.veganFree: _veganFreeFilterSet,
              });
            },
        child: Column(
          children: [
            _filtersOptions(
              'Gluten-Free',
              'Only include gluten-free meals',
              _glutenFreeFilterSet,
              (newValue) {
                setState(() {
                  _glutenFreeFilterSet = newValue;
                });
              },
            ),
            _filtersOptions(
              'lactose-Free',
              'Only include lactose-free meals',
              _lactoseFreeFilterSet,
              (newValue) {
                setState(() {
                  _lactoseFreeFilterSet = newValue;
                });
              },
            ),
            _filtersOptions(
              'vegetarian-Free',
              'Only include vegetarian-free meals',
              _vegetarianFreeFilterSet,
              (newValue) {
                setState(() {
                  _vegetarianFreeFilterSet = newValue;
                });
              },
            ),
            _filtersOptions(
              'vegan-Free',
              'Only include vegan-free meals',
              _veganFreeFilterSet,
              (newValue) {
                setState(() {
                  _veganFreeFilterSet = newValue;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
