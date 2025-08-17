import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:project1/Bloc/States/HistoryItemStates.dart';
import 'package:project1/Models/DonationHistory.dart';

class HistoryItemCubit extends Cubit<HistoryItemStates> {
  bool isActive;

  HistoryItemCubit({required this.isActive}) : super(HistoryItemInitial());

  Future<void> cancelRecurringDonation({
    required String token,
    required int id,
  }) async {
    emit(StopDonationLoading());

    final url = Uri.parse("http://10.0.2.2:8000/api/recurring/$id");

    try {
      final response = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final updatedDonation = DonationHistory.fromJson(data["info"]);
        isActive = updatedDonation.is_active;
        emit(StopDonationSuccess());
      } else {
        emit(StopDonationError("Failed with code: \${response.statusCode}"));
      }
    } catch (e) {
      emit(StopDonationError("Error: \$e"));
    }
  }
}
