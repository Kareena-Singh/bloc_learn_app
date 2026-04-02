import 'package:bloc_learn_app/model/login_req_model.dart';
import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {}

class LoginReqEvent extends LoginEvent {
  final LoginRequestModel? loginRequestModel;

  LoginReqEvent({required this.loginRequestModel});

  @override
  List<Object?> get props => [loginRequestModel];
}
