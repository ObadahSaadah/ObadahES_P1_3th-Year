import 'package:flutter/foundation.dart';
import 'package:project1/Models/NotificationModel.dart';



@immutable
abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final List<NotificationModel> notifications;

  NotificationLoaded(this.notifications);
}
