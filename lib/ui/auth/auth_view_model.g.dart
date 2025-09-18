// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_view_model.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthViewModel on _AuthViewModelBase, Store {
  late final _$isLoadingAtom =
      Atom(name: '_AuthViewModelBase.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$emailErrorAtom =
      Atom(name: '_AuthViewModelBase.emailError', context: context);

  @override
  String? get emailError {
    _$emailErrorAtom.reportRead();
    return super.emailError;
  }

  @override
  set emailError(String? value) {
    _$emailErrorAtom.reportWrite(value, super.emailError, () {
      super.emailError = value;
    });
  }

  late final _$genericErrorAtom =
      Atom(name: '_AuthViewModelBase.genericError', context: context);

  @override
  String? get genericError {
    _$genericErrorAtom.reportRead();
    return super.genericError;
  }

  @override
  set genericError(String? value) {
    _$genericErrorAtom.reportWrite(value, super.genericError, () {
      super.genericError = value;
    });
  }

  late final _$navigateToLoginWithEmailAtom = Atom(
      name: '_AuthViewModelBase.navigateToLoginWithEmail', context: context);

  @override
  String? get navigateToLoginWithEmail {
    _$navigateToLoginWithEmailAtom.reportRead();
    return super.navigateToLoginWithEmail;
  }

  @override
  set navigateToLoginWithEmail(String? value) {
    _$navigateToLoginWithEmailAtom
        .reportWrite(value, super.navigateToLoginWithEmail, () {
      super.navigateToLoginWithEmail = value;
    });
  }

  late final _$checkEmailAsyncAction =
      AsyncAction('_AuthViewModelBase.checkEmail', context: context);

  @override
  Future<void> checkEmail() {
    return _$checkEmailAsyncAction.run(() => super.checkEmail());
  }

  late final _$_AuthViewModelBaseActionController =
      ActionController(name: '_AuthViewModelBase', context: context);

  @override
  void clearGenericError() {
    final _$actionInfo = _$_AuthViewModelBaseActionController.startAction(
        name: '_AuthViewModelBase.clearGenericError');
    try {
      return super.clearGenericError();
    } finally {
      _$_AuthViewModelBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
emailError: ${emailError},
genericError: ${genericError},
navigateToLoginWithEmail: ${navigateToLoginWithEmail}
    ''';
  }
}
