class NotificationModel {
  final String title;
  final String message;
  final DateTime date;
  final bool isExpanded;

  NotificationModel({
    required this.title,
    required this.message,
    required this.date,
    this.isExpanded = false,
  });

  NotificationModel copyWith({
    String? title,
    String? message,
    DateTime? date,
    bool? isExpanded,
  }) {
    return NotificationModel(
      title: title ?? this.title,
      message: message ?? this.message,
      date: date ?? this.date,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}