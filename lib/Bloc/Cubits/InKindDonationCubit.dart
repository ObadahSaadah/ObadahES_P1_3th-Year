import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/States/InKindDonationStates.dart';
import 'package:project1/Models/InKindDonationForm.dart';

class InKindDonationCubit extends Cubit<InKindDonationState> {
  InKindDonationCubit() : super(InKindDonationInitial());

  Future<void> submitDonation({
    required String token,
    required List<Map<String, dynamic>> items,
    required int id,
  }) async {
    emit(InKindDonationLoading());

    final url =
        Uri.parse('http://10.0.2.2:8000/api/inkind/$id'); // endpoint المناسب

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"items": items}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> decoded = json.decode(response.body);
        final data = InKindDonationItemModel.fromJson(decoded);
        emit(InKindDonationSuccess(data));
      } else {
        emit(InKindDonationFailure());
      }
    } catch (e) {
      emit(InKindDonationFailure());
    }
  }
}
