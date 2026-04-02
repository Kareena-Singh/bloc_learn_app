import 'package:bloc_learn_app/bloc/login_event.dart';
import 'package:bloc_learn_app/bloc/login_state.dart';
import 'package:bloc_learn_app/model/login_resp_model.dart';
import 'package:bloc_learn_app/repo/login_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginReqEvent>((event, emit) async {
      emit(LoginLoadingState());

      try {
        LoginRespModel loginRespModel = await LoginRepo().login(
          event.loginRequestModel?.username ?? "",
          event.loginRequestModel?.password ?? "",
        );

        emit(LoginLoadedState(loginRespModel: loginRespModel));
      } catch (e) {
        emit(LoginErrorState(errorMsg: e.toString()));
      }
    });
  }
}
