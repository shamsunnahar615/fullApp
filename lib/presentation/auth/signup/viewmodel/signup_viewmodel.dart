import 'package:flutter/material.dart';

class SignupViewmodel extends ChangeNotifier {
  bool isChecked = false;
  bool isSecured = true;

  void toggleCheck(bool value) {
    isChecked = value;
    notifyListeners();
  }

  void togglePassword() {
    isSecured = !isSecured;
    notifyListeners();
  }
}
