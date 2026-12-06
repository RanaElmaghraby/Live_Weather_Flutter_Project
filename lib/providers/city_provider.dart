import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/city.dart';

class CityNotifier extends Notifier<City> {
  @override
  City build() {
    return const City(
      name: 'Cairo',
      latitude: 30.04,
      longitude: 31.24,
    );
  }

  void selectCity(City city) {
    state = city;
  }
}

final selectedCityProvider =
    NotifierProvider<CityNotifier, City>(CityNotifier.new);
