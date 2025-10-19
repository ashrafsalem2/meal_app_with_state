import 'package:flutter/material.dart';

enum Filter { gulten, lactose, vegetarian, vegen }

class FiltersWidget extends StatefulWidget {
  const FiltersWidget({super.key, required this.currentFilters});

  final Map<Filter, bool> currentFilters;

  @override
  State<FiltersWidget> createState() => _FiltersWidgetState();
}

class _FiltersWidgetState extends State<FiltersWidget> {
  var _GlutenVal = false;
  var _LactosVal = false;
  var _VegetrianVal = false;
  var _VeganVal = false;

  @override
  void initState() {
    super.initState();
    _GlutenVal = widget.currentFilters[Filter.gulten]!;
    _LactosVal = widget.currentFilters[Filter.lactose]!;
    _VegetrianVal = widget.currentFilters[Filter.vegetarian]!;
    _VeganVal = widget.currentFilters[Filter.vegen]!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Our Favorities')),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, results) {
          if (didPop) return;
          Navigator.of(context).pop({
            Filter.gulten: _GlutenVal,
            Filter.lactose: _LactosVal,
            Filter.vegetarian: _VegetrianVal,
            Filter.vegen: _VeganVal,
          });
        },
        child: Column(
          children: [
            SwitchListTile(
              value: _GlutenVal,
              onChanged: (newVal) {
                setState(() {
                  _GlutenVal = newVal;
                });
              },
              title: Text(
                'Gluten-Free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Contains only meals which is gulten free',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 33, right: 22),
            ),
            SwitchListTile(
              value: _LactosVal,
              onChanged: (newVal) {
                setState(() {
                  _LactosVal = newVal;
                });
              },
              title: Text(
                'Lactous-Free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Contains only meals which is Lactous free',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 33, right: 22),
            ),
            SwitchListTile(
              value: _VegetrianVal,
              onChanged: (newVal) {
                setState(() {
                  _VegetrianVal = newVal;
                });
              },
              title: Text(
                'Vegetarins',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Contains only meals which is vegetarins',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 33, right: 22),
            ),
            SwitchListTile(
              value: _VeganVal,
              onChanged: (newVal) {
                setState(() {
                  _VeganVal = newVal;
                });
              },
              title: Text(
                'Vegans',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              subtitle: Text(
                'Contains only meals which is Vegan',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              activeThumbColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 33, right: 22),
            ),
          ],
        ),
      ),
    );
  }
}
