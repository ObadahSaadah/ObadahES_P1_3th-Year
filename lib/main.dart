import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:project1/Bloc/Cubits/AuthCubit.dart';
import 'package:project1/Bloc/Cubits/CampaignCubit.dart';
import 'package:project1/Bloc/Cubits/DonationCubit.dart';
import 'package:project1/Bloc/Cubits/DonationHistory.dart';
import 'package:project1/Bloc/Cubits/NC.dart';
import 'package:project1/Pages/Campaigns/CampaignsDetailsPage.dart';
import 'package:project1/Pages/Campaigns/CampaignsPage.dart';
import 'package:project1/Pages/Donations/DonationCompletedPage.dart';
import 'package:project1/Pages/Donations/InKindDonationPage.dart';
import 'package:project1/Pages/Donations/DonationHistoryPage.dart';
import 'package:project1/Pages/Donations/InKindDonationPageCompleted.dart';
import 'package:project1/Pages/Donations/RecurringDonationCompletedPage.dart';
import 'package:project1/Pages/Donations/RecurringDonationPage.dart';
import 'package:project1/Pages/Donations/PaymentPage.dart';
import 'package:project1/Pages/NotificationsPage.dart';
import 'package:project1/Pages/homePage.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings =
      InitializationSettings(android: initializationSettingsAndroid);

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DonationCubit()),
        BlocProvider(create: (_) => AuthenticationCubit()),
        BlocProvider(create: (_) => CampaignCubit()),
        BlocProvider(create: (_) => DonationHistoryCubit()),
        BlocProvider(create: (_) => NotificationCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          HomePage.id: (context) => HomePage(),
          CampaignsPage.id: (context) => CampaignsPage(),
          CampaignsDetailsPage.id: (context) => CampaignsDetailsPage(),
          PaymentPage.id: (context) => PaymentPage(),
          DonationCompletedPage.id: (context) => DonationCompletedPage(),
          InKindDonationPage.id: (context) => InKindDonationPage(),
          RecurringDonationPage.id: (context) => RecurringDonationPage(),
          RecurringDonationCompletedPage.id: (context) =>
              RecurringDonationCompletedPage(),
          DonationHistoryPage.id: (context) => DonationHistoryPage(),
          InKindDonationPageCompleted.id: (context) =>
              InKindDonationPageCompleted(),
          NotificationsPage.id: (context) => NotificationsPage(),
        },
        initialRoute: HomePage.id);
  }
}
