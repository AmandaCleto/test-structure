abstract interface class IMaskRule {
  String getMaskedValue(String text);
  String getUnmaskedValue(String text);
}
