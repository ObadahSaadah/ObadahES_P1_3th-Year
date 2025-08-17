import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/Bloc/States/AuthStates.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthenticationCubit extends Cubit<AuthenticationState> {
  AuthenticationCubit() : super(AuthenticationState());

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';
    emit(AuthenticationState(token: token, isLoggedIn: token.isNotEmpty));
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    emit(AuthenticationState(token: token, isLoggedIn: true));
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    emit(AuthenticationState(token: '', isLoggedIn: false));
  }
}
