import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cities.dart';
import '../providers/city_provider.dart';
import '../core/app_colors.dart';

class CityDropdown extends ConsumerWidget {
  const CityDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);

    return DropdownButton(
      value: selectedCity,
      dropdownColor: AppColors.surface,
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 16,
      ),
      items: cities.map((city) {
        return DropdownMenuItem(
          value: city,
          child: Text(city.name),
        );
      }).toList(),
      onChanged: (city) {
        if (city != null) {
          ref
              .read(selectedCityProvider.notifier)
              .selectCity(city);
        }
      },
    );
  }
}
