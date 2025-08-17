class RecurringResponseModel {
  final String from;
  final String to;
  final int amount;
  final String paymentMethod;
  final DateTime time;
  final String typeOfRepetition;

  RecurringResponseModel({
    required this.from,
    required this.to,
    required this.amount,
    required this.paymentMethod,
    required this.time,
    required this.typeOfRepetition,
  });

  factory RecurringResponseModel.fromJson(Map<String, dynamic> json) {
    return RecurringResponseModel(
      from: json['from'] ?? "",
      to: json['to'] ?? "",
      amount: json['amount'] ?? "",
      paymentMethod: json['payment_method'] ?? "",
      time: DateTime.parse(json['time']),
      typeOfRepetition: json['type_of_repetition'] ?? "",
    );
  }
}
