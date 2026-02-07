import 'package:flutter/foundation.dart';

/// Represents the payment method for the car purchase.
enum PaymentMethod {
  cash,
  installments,
}

/// Represents the details of the car being purchased at the time of the request.
/// This snapshots the car data to ensure price/details remain consistent even if the catalog changes.
class PurchasedCarDetails {
  final String carId;
  final String modelName;
  final int year;
  final double price;

  const PurchasedCarDetails({
    required this.carId,
    required this.modelName,
    required this.year,
    required this.price,
  });

  factory PurchasedCarDetails.fromJson(Map<String, dynamic> json) {
    return PurchasedCarDetails(
      carId: json['carId'] as String,
      modelName: json['modelName'] as String,
      year: json['year'] as int,
      price: (json['price'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'carId': carId,
      'modelName': modelName,
      'year': year,
      'price': price,
    };
  }
}

/// Represents a bank option for financing.
class BankDetails {
  final String id;
  final String name;
  final double interestRate; // APR (e.g., 8.5 for 8.5%)

  const BankDetails({
    required this.id,
    required this.name,
    required this.interestRate,
  });

  factory BankDetails.fromJson(Map<String, dynamic> json) {
    return BankDetails(
      id: json['id'] as String,
      name: json['name'] as String,
      interestRate: (json['interestRate'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'interestRate': interestRate,
    };
  }
}

/// Represents the specific installment plan selected by the user.
class InstallmentPlanDetails {
  final int durationMonths; // e.g., 24, 36, 48
  final double downPaymentAmount; // e.g., 370,000
  final double downPaymentPercentage; // e.g., 20.0 for 20%
  final double monthlyInstallment; // e.g., 67,613
  final double totalPayable; // e.g., 1,992,722
  final double apr; // The APR applied for this specific plan (usually matches bank's APR)

  const InstallmentPlanDetails({
    required this.durationMonths,
    required this.downPaymentAmount,
    required this.downPaymentPercentage,
    required this.monthlyInstallment,
    required this.totalPayable,
    required this.apr,
  });

  factory InstallmentPlanDetails.fromJson(Map<String, dynamic> json) {
    return InstallmentPlanDetails(
      durationMonths: json['durationMonths'] as int,
      downPaymentAmount: (json['downPaymentAmount'] as num).toDouble(),
      downPaymentPercentage: (json['downPaymentPercentage'] as num).toDouble(),
      monthlyInstallment: (json['monthlyInstallment'] as num).toDouble(),
      totalPayable: (json['totalPayable'] as num).toDouble(),
      apr: (json['apr'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'durationMonths': durationMonths,
      'downPaymentAmount': downPaymentAmount,
      'downPaymentPercentage': downPaymentPercentage,
      'monthlyInstallment': monthlyInstallment,
      'totalPayable': totalPayable,
      'apr': apr,
    };
  }
}

/// Main model representing a car purchase request.
class CarPurchaseRequestModel {
  final String id; // Unique request ID
  final String userId; // ID of the user making the request
  final PurchasedCarDetails carDetails;
  final PaymentMethod paymentMethod;
  final BankDetails? selectedBank; // Nullable if paymentMethod is Cash
  final InstallmentPlanDetails? installmentPlan; // Nullable if paymentMethod is Cash
  final DateTime requestDate;
  final String status; // e.g., "pending", "approved", "rejected"

  const CarPurchaseRequestModel({
    required this.id,
    required this.userId,
    required this.carDetails,
    required this.paymentMethod,
    this.selectedBank,
    this.installmentPlan,
    required this.requestDate,
    this.status = 'pending',
  });

  factory CarPurchaseRequestModel.fromJson(Map<String, dynamic> json) {
    return CarPurchaseRequestModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      carDetails: PurchasedCarDetails.fromJson(json['carDetails'] as Map<String, dynamic>),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.toString().split('.').last == json['paymentMethod'],
        orElse: () => PaymentMethod.cash,
      ),
      selectedBank: json['selectedBank'] != null
          ? BankDetails.fromJson(json['selectedBank'] as Map<String, dynamic>)
          : null,
      installmentPlan: json['installmentPlan'] != null
          ? InstallmentPlanDetails.fromJson(json['installmentPlan'] as Map<String, dynamic>)
          : null,
      requestDate: DateTime.parse(json['requestDate'] as String),
      status: json['status'] as String? ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'carDetails': carDetails.toJson(),
      'paymentMethod': paymentMethod.toString().split('.').last,
      'selectedBank': selectedBank?.toJson(),
      'installmentPlan': installmentPlan?.toJson(),
      'requestDate': requestDate.toIso8601String(),
      'status': status,
    };
  }

  /// Creates a copy of this model with the given fields replaced with the new values.
  CarPurchaseRequestModel copyWith({
    String? id,
    String? userId,
    PurchasedCarDetails? carDetails,
    PaymentMethod? paymentMethod,
    BankDetails? selectedBank,
    InstallmentPlanDetails? installmentPlan,
    DateTime? requestDate,
    String? status,
  }) {
    return CarPurchaseRequestModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      carDetails: carDetails ?? this.carDetails,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      selectedBank: selectedBank ?? this.selectedBank,
      installmentPlan: installmentPlan ?? this.installmentPlan,
      requestDate: requestDate ?? this.requestDate,
      status: status ?? this.status,
    );
  }
}
