import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/api_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiService apiService = ApiService();

  AuthBloc() : super(AuthInitial()) {
    on<VerifyUserEvent>(_onVerifyUser);
    on<LoginRegisterEvent>(_onLoginRegister);
    on<LogoutEvent>(_onLogout);
  }

  void _onVerifyUser(VerifyUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result = await apiService.verifyUser(event.phoneNumber);
      emit(UserVerified(result['user_exists'] ?? false));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  void _onLoginRegister(
      LoginRegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final result =
          await apiService.loginRegister(event.phoneNumber, event.name);
      if (result['token'] != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('jwt_token', result['token']);
        emit(AuthSuccess(result['token']));
      } else {
        emit(AuthError('Login failed'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  void _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    emit(AuthInitial());
  }
}
