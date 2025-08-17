import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:project1/Bloc/States/DonationHistory.dart';
import 'dart:convert';
import 'package:project1/Models/DonationHistory.dart';

class DonationHistoryCubit extends Cubit<DonationHistoryState> {
  DonationHistoryCubit() : super(DonationHistoryInitial());

  String convertDateFormat(String inputDate) {
    final parts = inputDate.split('/');
    if (parts.length != 3) return inputDate;
    final day = parts[0];
    final month = parts[1];
    final year = parts[2];
    return '$year-$month-$day';
  }

  Future<void> getAllRecurringDonations({
    required String token,
  }) async {
    emit(DonationHistoryLoading());
    final url = Uri.parse("http://10.0.2.2:8000/api/recurring");
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> historyJson = data['recurring_donations'];
        final List<DonationHistory> history =
            historyJson.map((json) => DonationHistory.fromJson(json)).toList();
        emit(DonationHistorySuccess(history));
      } else {
        emit(DonationHistoryError("${response.statusCode}"));
      }
    } catch (e) {
      emit(DonationHistoryError("$e"));
    }
  }
}
