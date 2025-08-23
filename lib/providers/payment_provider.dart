import 'package:flutter/material.dart';

class PaymentProvider extends ChangeNotifier
{
  int? _selectedValue;

  int? get selectedValue => _selectedValue;

  void getValue(int value)
  {
    _selectedValue = value;
    notifyListeners();
  }

   void clearSelection() {
    _selectedValue = null;
    notifyListeners();
   }

}