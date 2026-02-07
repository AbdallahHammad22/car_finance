enum ApplicationStatus {
  pending,
  approved,
  rejected,
}

class ApplicationModel {
  final String id;
  final String carName;
  final String date;
  final double amount;
  final ApplicationStatus status;

  const ApplicationModel({
    required this.id,
    required this.carName,
    required this.date,
    required this.amount,
    required this.status,
  });
}
