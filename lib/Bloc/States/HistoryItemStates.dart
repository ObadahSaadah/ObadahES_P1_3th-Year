abstract class HistoryItemStates {}

class HistoryItemInitial extends HistoryItemStates {}

class StopDonationLoading extends HistoryItemStates {}

class StopDonationSuccess extends HistoryItemStates {}

class StopDonationError extends HistoryItemStates {
  final String message;
  StopDonationError(this.message);
}
