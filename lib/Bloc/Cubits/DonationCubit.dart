import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:project1/Bloc/States/RecurringDonationStates.dart';
import 'package:project1/Models/CompletedRecurringDonation.dart';

class DonationCubit extends Cubit<DonationState> {
  DonationCubit() : super(DonationInitial());
  String convertDateFormat(String inputDate) {
    final parts = inputDate.split('/');
    if (parts.length != 3) return inputDate;
    final day = parts[0];
    final month = parts[1];
    final year = parts[2];
    return '$year-$month-$day';
  }

  Future<void> sendRecurringDonation({
    required String amount,
    required String period,
    required String startDate,
    required String type,
    required String walletPin,
    required String reminderNotification,
    required String token,
  }) async {
    emit(DonationVerifying());

    final url = Uri.parse('http://10.0.2.2:8000/api/recurring');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          "amount": double.parse(amount),
          "period": period.toLowerCase(),
          "start_date": convertDateFormat(startDate),
          "type": "food",
          "wallet_pin": walletPin,
          "reminder_notification":
              reminderNotification.toLowerCase().replaceAll(' ', '_'),
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final recurringResponse = RecurringResponseModel.fromJson(data);

        emit(DonationSuccess(recurringResponse));
      } else {
        emit(DonationFailure('Failed with status: ${response.statusCode}'));
      }
    } catch (e) {
      print(e);
    }
  }
}
