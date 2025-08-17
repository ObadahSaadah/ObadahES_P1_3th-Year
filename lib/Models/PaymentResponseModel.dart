class PaymentResponseModel {
  final String from;
  final String to;
  final int amount;
  final String paymentMethod;
  final DateTime time;
  final String message;

  PaymentResponseModel({
    required this.from,
    required this.to,
    required this.amount,
    required this.paymentMethod,
    required this.time,
    required this.message,
  });

  factory PaymentResponseModel.fromJson(Map<String, dynamic> json) {
    return PaymentResponseModel(
      from: json['from'] ?? "",
      to: json['to'] ?? "",
      amount: json['amount'] ?? "",
      paymentMethod: json['payment method'] ?? "",
      time: DateTime.parse(json['time']),
      message: json['message'] ?? "",
    );
  }
}
