import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class VerifyUserEvent extends AuthEvent {
  final String phoneNumber;
  const VerifyUserEvent(this.phoneNumber);

  @override
  List<Object> get props => [phoneNumber];
}

class LoginRegisterEvent extends AuthEvent {
  final String phoneNumber;
  final String? name;
  const LoginRegisterEvent(this.phoneNumber, this.name);

  @override
  List<Object> get props => [phoneNumber, name ?? ''];
}

class LogoutEvent extends AuthEvent {}
