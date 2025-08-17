// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:project1/Bloc/States/NotificationStates.dart';
// import 'package:project1/Models/NotificationModel.dart';

// class NotificationCubit extends Cubit<NotificationState> {
//   NotificationCubit() : super(NotificationInitial());

//   void toggleExpanded(int index) {
//     if (state is NotificationLoaded) {
//       final current = (state as NotificationLoaded).notifications;
//       final updated = List<NotificationModel>.from(current);
//       updated[index] =
//           updated[index].copyWith(isExpanded: !updated[index].isExpanded);
//       emit(NotificationLoaded(updated));
//     }
//   }

//   void loadNotifications() {
//     final List<NotificationModel> data = [
//       NotificationModel(
//         title: "title 1",
//         message: "obadah is the best programmer in the world",
//         date: DateTime.now().subtract(Duration(hours: 1)),
//       ),
//       NotificationModel(
//         title: "title 2",
//         message:
//             "I am an engineer, I like my major and I am looking forward to studying English for travel",
//         date: DateTime.now().subtract(Duration(days: 1)),
//       ),
//     ];

//     emit(NotificationLoaded(data));
//   }
// }
