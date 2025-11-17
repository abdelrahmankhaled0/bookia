import 'package:bookia/features/auth/data/models/request/auth_params.dart';
import 'package:bookia/features/auth/data/repo/auth_repo.dart';
import 'package:bookia/features/auth/presentations/cubit/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(AuthInitialState());

  static AuthCubit get(context) => BlocProvider.of(context);

  var userNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  register() async {
    emit(AuthLoadingRegisterState());
    var registerParams = AuthParams(
      email: emailController.text,
      password: passwordController.text,
      name: userNameController.text,
      passwordConfirmation: confirmPasswordController.text,
    );
    var res = await AuthRepo.register(registerParams);
    if (res != null) {
      emit(AuthSuccessRegisterState());
    } else {
      emit(AuthErrorRegisterState());
    }
  }

  login() async {
    emit(AuthLoadingLoginState());
    var loginParams = AuthParams(
      email: emailController.text,
      password: passwordController.text,
    );
    var res = await AuthRepo.login(loginParams);
    if (res != null) {
      emit(AuthSuccessLoginState());
    } else {
      emit(AuthErrorLoginState());
    }
  }
}
