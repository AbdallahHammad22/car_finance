import 'package:flutter/material.dart';
import 'dart:math';
import '../../../data/models/car_model.dart';
import '../model/car_purchase_request_model.dart';

class PurchaseProvider extends ChangeNotifier {
  final CarModel car;

  // State
  int _currentStep = 0;
  PaymentMethod? _selectedPaymentMethod;
  BankDetails? _selectedBank;

  // Installment State
  int _selectedDurationMonths = 24;
  double _downPaymentPercentage = 20.0;

  // Available Data
  final List<int> durationOptions = [24, 36, 48, 60];
  final List<BankDetails> availableBanks = [
    const BankDetails(
      id: '1',
      name: 'National Bank of Egypt',
      interestRate: 8.5,
    ),
    const BankDetails(id: '2', name: 'Banque Misr', interestRate: 8.0),
    const BankDetails(id: '3', name: 'CIB', interestRate: 9.2),
    const BankDetails(
      id: '4',
      name: 'Arab African Int. Bank',
      interestRate: 8.7,
    ),
    const BankDetails(id: '5', name: 'QNB Alahli', interestRate: 9.0),
  ];

  PurchaseProvider({required this.car});

  // Getters
  int get currentStep => _currentStep;
  PaymentMethod? get selectedPaymentMethod => _selectedPaymentMethod;
  BankDetails? get selectedBank => _selectedBank;
  int get selectedDurationMonths => _selectedDurationMonths;
  double get downPaymentPercentage => _downPaymentPercentage;

  double get downPaymentAmount => car.price * (_downPaymentPercentage / 100);

  InstallmentPlanDetails? get calculatedInstallmentPlan {
    if (_selectedPaymentMethod != PaymentMethod.installments ||
        _selectedBank == null) {
      return null;
    }

    final principal = car.price - downPaymentAmount;
    final ratePerMonth = (_selectedBank!.interestRate / 100) / 12;
    // Simple interest calculation for demo purposes or PMT formula?
    // Usually car loans use flat rate or reducing balance.
    // Let's use a standard PMT formula: P * r * (1 + r)^n / ((1 + r)^n - 1)

    // However, the user prompt example: 370,000 (20%) down, 67,613 monthly, total 1,992,722.
    // Price = 1,850,000. Down = 370,000. Loan = 1,480,000.
    // 24 months. Total = 67613 * 24 + 370000 = 1,622,712 + 370,000 = 1,992,712.
    // Interest paid = 1,622,712 - 1,480,000 = 142,712.
    // This is close to 9.6% total interest over 2 years (approx 4.8% flat per year).
    // Let's stick to the prompt's implied logic or simple calculation.

    // Let's implement standard PMT for accuracy given the APR.
    final monthlyPayment =
        (principal *
            ratePerMonth *
            pow(1 + ratePerMonth, _selectedDurationMonths)) /
        (pow(1 + ratePerMonth, _selectedDurationMonths) - 1);

    // Total Payable = Down Payment + (Monthly * Months)
    final totalPayable =
        downPaymentAmount + (monthlyPayment * _selectedDurationMonths);

    return InstallmentPlanDetails(
      durationMonths: _selectedDurationMonths,
      downPaymentAmount: downPaymentAmount,
      downPaymentPercentage: _downPaymentPercentage,
      monthlyInstallment: monthlyPayment,
      totalPayable: totalPayable,
      apr: _selectedBank!.interestRate,
    );
  }

  // Setters & Actions
  void setStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  void selectPaymentMethod(PaymentMethod method) {
    _selectedPaymentMethod = method;
    if (method == PaymentMethod.cash) {
      _selectedBank = null;
    }
    notifyListeners();
  }

  void selectBank(BankDetails bank) {
    _selectedBank = bank;
    notifyListeners();
  }

  void updateInstallmentPlan({int? months, double? percentage}) {
    if (months != null) _selectedDurationMonths = months;
    if (percentage != null) _downPaymentPercentage = percentage;
    notifyListeners();
  }

  bool get canProceed {
    switch (_currentStep) {
      case 0: // Payment Method
        return _selectedPaymentMethod != null;
      case 1: // Bank Selection (only if installments)
        if (_selectedPaymentMethod == PaymentMethod.cash) return true;
        return _selectedBank != null;
      case 2: // Installment Plan
        return true; // Defaults are set
      default:
        return true;
    }
  }

  void nextStep() {
    if (_currentStep == 0 && _selectedPaymentMethod == PaymentMethod.cash) {
      // Skip bank & installment steps
      _currentStep = 3; // Review
    } else {
      _currentStep++;
    }
    notifyListeners();
  }

  void previousStep() {
    if (_currentStep == 3 && _selectedPaymentMethod == PaymentMethod.cash) {
      _currentStep = 0;
    } else {
      _currentStep--;
    }
    notifyListeners();
  }

  Future<bool> submitApplication() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}
