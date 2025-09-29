import 'package:mobx/mobx.dart';

part 'custom_text_field_controller.g.dart';

class CustomTextFieldController = CustomTextFieldControllerBase with _$CustomTextFieldController;

abstract class CustomTextFieldControllerBase with Store {
  @readonly
  bool? _isErrorTextClear;

  @action
  shouldClearErrorText(bool value) => _isErrorTextClear = value;
}
