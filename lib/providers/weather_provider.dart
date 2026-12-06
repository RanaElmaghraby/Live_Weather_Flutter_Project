
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/weather.dart';
import 'weather_repo_provider.dart';
import 'city_provider.dart';

final weatherProvider = FutureProvider<Weather>((ref) async {
  final repo = ref.watch(weatherRepoProvider);

  final city = ref.watch(selectedCityProvider);

  return repo.getWeather(
    city.latitude,
    city.longitude,
  );
});
