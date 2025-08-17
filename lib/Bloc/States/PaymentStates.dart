import 'package:project1/Models/PaymentResponseModel.dart';

abstract class PaymentState {}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentSuccess extends PaymentState {
  final PaymentResponseModel data;
  PaymentSuccess(this.data);
}

class PaymentFailure extends PaymentState {
  final String errorMessage;
  PaymentFailure(this.errorMessage);
}
