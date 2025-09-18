import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';
import 'package:teste/core/exceptions.dart';
import 'package:teste/data/respositories/auth/auth_respository.dart';
import 'package:teste/domain/validators/auth_validator.dart';

part 'auth_view_model.g.dart';

class AuthViewModel = _AuthViewModelBase with _$AuthViewModel;

abstract class _AuthViewModelBase with Store {
  final IAuthRepository _repository;
  _AuthViewModelBase(this._repository);

  final emailController = TextEditingController();

  @observable
  bool isLoading = false;

  @observable
  String? emailError;

  @observable
  String? genericError;

  @observable
  String? navigateToLoginWithEmail;

  @action
  Future<void> checkEmail() async {
    isLoading = true;
    emailError = null;
    genericError = null;
    navigateToLoginWithEmail = null;

    try {
      final email = emailController.text;

      AuthValidator.validateEmail(email);

      final result = await _repository.checkEmail(email);

      result.fold(
        (success) {
          navigateToLoginWithEmail = email;
        },
        (error) {
          if (error is ValidationException) {
            emailError = error.message;
          } else {
            genericError = error.toString();
          }
        },
      );
    } on ValidationException catch (e) {
      emailError = e.message;
    }

    isLoading = false;
  }

  @action
  void clearGenericError() {
    genericError = null;
  }
}
