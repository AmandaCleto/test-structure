// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_text_field_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CustomTextFieldController on CustomTextFieldControllerBase, Store {
  late final _$_isErrorTextClearAtom = Atom(
    name: 'CustomTextFieldControllerBase._isErrorTextClear',
    context: context,
  );

  bool? get isErrorTextClear {
    _$_isErrorTextClearAtom.reportRead();
    return super._isErrorTextClear;
  }

  @override
  bool? get _isErrorTextClear => isErrorTextClear;

  @override
  set _isErrorTextClear(bool? value) {
    _$_isErrorTextClearAtom.reportWrite(value, super._isErrorTextClear, () {
      super._isErrorTextClear = value;
    });
  }

  late final _$CustomTextFieldControllerBaseActionController = ActionController(
    name: 'CustomTextFieldControllerBase',
    context: context,
  );

  @override
  dynamic shouldClearErrorText(bool value) {
    final _$actionInfo = _$CustomTextFieldControllerBaseActionController
        .startAction(
          name: 'CustomTextFieldControllerBase.shouldClearErrorText',
        );
    try {
      return super.shouldClearErrorText(value);
    } finally {
      _$CustomTextFieldControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
