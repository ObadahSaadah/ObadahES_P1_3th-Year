import 'package:project1/Models/CompletedRecurringDonation.dart';

abstract class DonationState {}

class DonationInitial extends DonationState {}

class DonationVerifying extends DonationState {}

class DonationSuccess extends DonationState {
  final RecurringResponseModel data;
  DonationSuccess(this.data);
}

class DonationFailure extends DonationState {
  final String errorMessage;
  DonationFailure(this.errorMessage);
}
