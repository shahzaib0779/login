import 'package:flutter/material.dart';

class PasswordModel with ChangeNotifier {
 
  bool toggleText =true;

  bool get isTextObscured => toggleText;
  
  void togglePassword()
  {

      toggleText = !toggleText;
      notifyListeners();
  }

}