import 'package:flutter/material.dart';
import 'package:teste/ui/shared/theme/dok_colors.dart';

@protected
class ErrorDecoration {
  final DokColors _colorsTheme = const DokColors();
  OutlineInputBorder outlineInputBorderError() {
    return OutlineInputBorder(
      borderSide: BorderSide(width: 1, color: _colorsTheme.systemError),
      borderRadius: const BorderRadius.all(Radius.circular(4.0)),
    );
  }
}

@protected
class FocusDecoration {
  final DokColors _colorsTheme = const DokColors();
  bool? readonly = false;
  FocusDecoration({this.readonly});

  OutlineInputBorder outlineInputBorderFocus() {
    return OutlineInputBorder(
      borderSide: BorderSide(
          width: 1,
          color:
              readonly == true ? _colorsTheme.gray600 : _colorsTheme.textLight),
      borderRadius: const BorderRadius.all(Radius.circular(4.0)),
    );
  }
}

@protected
class EnabledDecoration {
  final DokColors _colorsTheme = const DokColors();
  OutlineInputBorder outlineInputBorderEnabled() {
    return OutlineInputBorder(
      borderSide: BorderSide(width: 1, color: _colorsTheme.gray600),
      borderRadius: const BorderRadius.all(Radius.circular(4.0)),
    );
  }
}
