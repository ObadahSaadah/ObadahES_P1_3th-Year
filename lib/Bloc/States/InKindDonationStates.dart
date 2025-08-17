import 'package:project1/Models/InKindDonationForm.dart';

abstract class InKindDonationState {}

class InKindDonationInitial extends InKindDonationState {}

class InKindDonationLoading extends InKindDonationState {}

class InKindDonationSuccess extends InKindDonationState {
  final InKindDonationItemModel items;
  InKindDonationSuccess(this.items);
}

class InKindDonationFailure extends InKindDonationState {}
