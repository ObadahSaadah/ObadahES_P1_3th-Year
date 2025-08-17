import 'package:project1/Models/DonationHistory.dart';

abstract class DonationHistoryState {}

class DonationHistoryInitial extends DonationHistoryState {}

class DonationHistoryLoading extends DonationHistoryState {}

class DonationHistorySuccess extends DonationHistoryState {
  final List<DonationHistory> history;
  DonationHistorySuccess(this.history);
}

class DonationHistoryError extends DonationHistoryState {
  final String message;
  DonationHistoryError(this.message);
}
