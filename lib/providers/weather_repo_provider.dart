import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repo/weather_repo.dart';
import 'dio_provider.dart';

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);

  return WeatherRepo(dio);
});