import 'package:flutter/material.dart';
import '../../../data/data_sources/car_data_source.dart';
import '../../../data/models/car_model.dart';

class HomeProvider extends ChangeNotifier {
  final CarDataSource _dataSource = CarDataSource();

  List<CarModel> _featuredCars = [];
  List<CarModel> _popularCars = [];
  bool _isLoading = true;

  List<CarModel> get featuredCars => _featuredCars;
  List<CarModel> get popularCars => _popularCars;
  bool get isLoading => _isLoading;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    final results = await Future.wait([
      _dataSource.getFeaturedCars(),
      _dataSource.getPopularCars(),
    ]);

    _featuredCars = results[0];
    _popularCars = results[1];
    _isLoading = false;
    notifyListeners();
  }
}
