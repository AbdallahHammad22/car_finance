import 'package:flutter/material.dart';
import '../../../data/data_sources/car_data_source.dart';
import '../../../data/models/car_model.dart';

class SearchProvider extends ChangeNotifier {
  final CarDataSource _dataSource = CarDataSource();

  List<CarModel> _allCars = [];
  List<CarModel> _filteredCars = [];
  bool _isLoading = true;
  String _searchQuery = '';

  List<CarModel> get cars => _filteredCars;
  bool get isLoading => _isLoading;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    _allCars = await _dataSource.getAllCars();
    _filterCars();
    
    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _filterCars();
    notifyListeners();
  }

  void _filterCars() {
    if (_searchQuery.isEmpty) {
      _filteredCars = List.from(_allCars);
    } else {
      final lowerQuery = _searchQuery.toLowerCase();
      _filteredCars = _allCars.where((car) {
        return car.brand.toLowerCase().contains(lowerQuery) ||
            car.name.toLowerCase().contains(lowerQuery);
      }).toList();
    }
  }
}
