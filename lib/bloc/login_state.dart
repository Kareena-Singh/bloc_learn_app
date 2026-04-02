import 'package:bloc_learn_app/model/login_resp_model.dart';
import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {}

class LoginInitialState extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginLoadingState extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginLoadedState extends LoginState {
  final LoginRespModel? loginRespModel;

  LoginLoadedState({required this.loginRespModel});

  @override
  List<Object?> get props => [loginRespModel];
}

class LoginErrorState extends LoginState {
  final String? errorMsg;

  LoginErrorState({this.errorMsg});

  @override
  List<Object?> get props => [errorMsg];
}
