abstract interface class IIcon {
  bool get hasError;
  String? get errorMessage;

  void setErrorMessage(String? message);
  void setHasError(bool value);
  void clearError();
}
