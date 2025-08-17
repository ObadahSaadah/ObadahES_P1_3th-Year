class DonationHistory {
  int id;
  String amount;
  String type;
  String start_date;
  String next_run;
  String period;
  int run_count;
  bool is_active;
  DonationHistory({
    required this.id,
    required this.amount,
    required this.type,
    required this.period,
    required this.start_date,
    required this.next_run,
    required this.run_count,
    required this.is_active,
  });

  factory DonationHistory.fromJson(Map<String, dynamic> json) {
    return DonationHistory(
      id: json['id'] ?? "",
      amount: json['amount'] ?? "",
      type: json['type'] ?? "",
      period: json['period'] ?? "",
      start_date: json['start_date'] ?? "",
      next_run: json['next_run'] ?? "",
      run_count: json['run_count'] ?? "",
      is_active: json['is_active'] ?? "",
    );
  }
}
