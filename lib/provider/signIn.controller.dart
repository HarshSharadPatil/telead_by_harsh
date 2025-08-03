

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SignInProvider with ChangeNotifier {
  bool _checkbox = false;
  bool get Checkbox => _checkbox;

   void toggleCheckbox(bool? value) {
    _checkbox = value ?? false;
    notifyListeners(); 
  }
  
}