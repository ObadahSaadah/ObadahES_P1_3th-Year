import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:project1/Bloc/States/PaymentStates.dart';
import 'package:project1/Models/PaymentResponseModel.dart';

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit() : super(PaymentInitial());

  Future<void> payment({
    required double amount,
    required int wallet_pin,
    required String token,
  }) async {
    final url = Uri.parse("http://10.0.2.2:8000/api/donate");
    emit(PaymentLoading());

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({"amount": amount, "wallet_pin": wallet_pin}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final paymentResponse = PaymentResponseModel.fromJson(data);

        emit(PaymentSuccess(paymentResponse));
      } else {
        emit(PaymentFailure('Failed with status: ${response.statusCode}'));
      }
    } catch (e) {
      emit(PaymentFailure(e.toString()));
    }
  }
}
