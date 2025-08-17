import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:project1/main.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:project1/Models/NotificationModel.dart';
import 'package:project1/Bloc/States/NotificationStates.dart';

class NotificationCubit extends Cubit<NotificationState> {
  late IO.Socket socket;
  List<NotificationModel> notifications = [];

  NotificationCubit() : super(NotificationInitial()) {
    connectToSocket();
  }

  void connectToSocket() {
    socket = IO.io(
      'http://10.0.2.2:3000',
      <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': true,
      },
    );

    socket.onConnect((_) {
      print('Socket connected: ${socket.connected}');
      emit(NotificationLoaded([]));
    });
    socket.emit('login', {
      "token":
          "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2xvZ2luIiwiaWF0IjoxNzU1MDg4MTI5LCJleHAiOjE3NTUwOTg5MjksIm5iZiI6MTc1NTA4ODEyOSwianRpIjoiN0hKanlIaDBRektFTlZUVCIsInN1YiI6IjciLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.Dp6I0woRwLnL2FuO6nrr58L3DVNSzgCf1u8ZYhS2YGM"
    });

    socket.emit('ping', "Obadah Is Smart ");

    socket.on('notification', (data) async {
      print('Notification received: $data');

      final newNotification = NotificationModel(
        title: data['title'] ?? 'UnKnown',
        message: data['message'] ?? '',
        date: DateTime.tryParse(data['createdAt'] ?? '') ?? DateTime.now(),
      );

      notifications.insert(0, newNotification);
      emit(NotificationLoaded(List.from(notifications)));

      // const AndroidNotificationDetails androidPlatformChannelSpecifics =
      //     AndroidNotificationDetails(
      //   'socket_channel',
      //   'Socket Notifications',
      //   channelDescription: 'Notifications from socket server',
      //   importance: Importance.max,
      //   priority: Priority.high,
      //   ticker: 'ticker',
      // );

      // const NotificationDetails platformChannelSpecifics =
      //     NotificationDetails(android: androidPlatformChannelSpecifics);

      // await flutterLocalNotificationsPlugin.show(
      //   0,
      //   newNotification.title,
      //   newNotification.message,
      //   platformChannelSpecifics,
      // );
    });

    socket.onAny((event, data) {
      print('Received event: $event, data: $data');
    });

    socket.on('disconnect_reason', (reason) {
      print('Disconnected: $reason');
    });

    socket.on('data', (data) {
      print('Data received: $data');
    });

    socket.onError((err) {
      print('Socket error: $err');
    });
    socket.onDisconnect((_) {
      print(' Socket disconnected');
    });
  }

  void toggleExpanded(int index) {
    final currentState = state;
    if (currentState is NotificationLoaded) {
      final updatedList =
          List<NotificationModel>.from(currentState.notifications);
      final notif = updatedList[index];
      updatedList[index] = notif.copyWith(isExpanded: !notif.isExpanded);
      emit(NotificationLoaded(updatedList));
    }
  }

  // void disconnect() {
  //   socket.disconnect();
  //   print("Disconnected");
  // }
}
