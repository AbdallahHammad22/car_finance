import 'package:flutter/material.dart';
import '../model/application_model.dart';

class ApplicationsProvider extends ChangeNotifier {
  List<ApplicationModel> _applications = [];
  bool _isLoading = true;

  List<ApplicationModel> get applications => _applications;
  bool get isLoading => _isLoading;

  Future<void> loadApplications() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate API call

    _applications = [
      const ApplicationModel(
        id: '1',
        carName: 'BMW X5 M Sport',
        date: 'Oct 24, 2024',
        amount: 5200000,
        status: ApplicationStatus.pending,
      ),
      const ApplicationModel(
        id: '2',
        carName: 'Tesla Model 3',
        date: 'Sep 15, 2024',
        amount: 2800000,
        status: ApplicationStatus.approved,
      ),
      const ApplicationModel(
        id: '3',
        carName: 'Mercedes-Benz C-Class',
        date: 'Aug 02, 2024',
        amount: 3500000,
        status: ApplicationStatus.rejected,
      ),
      const ApplicationModel(
        id: '4',
        carName: 'Audi Q8',
        date: 'Jul 10, 2024',
        amount: 4800000,
        status: ApplicationStatus.approved,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }
}
