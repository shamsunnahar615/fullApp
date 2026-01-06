import 'package:flutter/foundation.dart';

class LoginViewmodel extends ChangeNotifier {
  bool isChecked = false;

  void toggle(bool value) {
    isChecked = value;
    notifyListeners();
  }
}
