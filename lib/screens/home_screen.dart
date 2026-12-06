import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/app_colors.dart';
import '../models/city.dart';
import '../models/weather.dart';
import '../providers/city_provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/welcome_panel.dart';
import '../widgets/city_dropdown.dart';
import '../widgets/weather_icon.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider);
    final selectedCity = ref.watch(selectedCityProvider);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 700;

          if (isWide) {
            return Row(
              children: [
                const Expanded(
                  flex: 6,
                  child: WelcomePanel(),
                ),
                Expanded(
                  flex: 4,
                  child: _buildWeatherScreen(
                    ref,
                    selectedCity,
                    weatherAsync,
                  ),
                ),
              ],
            );
          }

          return Column(
            children: [
              const Expanded(
                flex: 3,
                child: WelcomePanel(),
              ),
              Expanded(
                flex: 2,
                child: _buildWeatherScreen(
                  ref,
                  selectedCity,
                  weatherAsync,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Weather Screen - Right Side
  Widget _buildWeatherScreen(
    WidgetRef ref,
    City selectedCity,
    AsyncValue<Weather> weatherAsync,
  ) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Live Weather',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ref.invalidate(weatherProvider);
                    },
                    icon: const Icon(
                      Icons.refresh,
                      color: AppColors.primary,
                    ),
                    tooltip: 'Refresh Weather',
                  ),
                ],
              ),

              const SizedBox(height: 35),

              const Text(
                'Choose your city',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 10),

              // City Dropdown
              const CityDropdown(),

              const SizedBox(height: 25),

              // Selected City
              Text(
                selectedCity.name,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 30),

              // Weather Data
              weatherAsync.when(
                loading: () {
                  return const CircularProgressIndicator(
                    color: AppColors.secondary,
                  );
                },

                data: (weather) {
                  return Column(
                    children: [
                      WeatherIcon(
                        temperature: weather.temperature,
                      ),

                      const SizedBox(height: 25),

                      Text(
                        '${weather.temperature} °C',
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.air,
                            color: AppColors.secondary,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            'Wind Speed: ${weather.windSpeed} km/h',
                            style: const TextStyle(
                              fontSize: 17,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },

                error: (error, stackTrace) {
                  return Column(
                    children: [
                      const Icon(
                        Icons.wifi_off,
                        size: 55,
                        color: AppColors.accent,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Unable to load weather',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 17,
                        ),
                      ),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          ref.invalidate(weatherProvider);
                        },
                        child: const Text('Try Again'),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
