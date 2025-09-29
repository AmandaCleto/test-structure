abstract interface class IError {
  bool get hasError;
  String? get errorMessage;

  void setErrorMessage(String? message);
  void setHasError(bool value);
  void clearError();
}
