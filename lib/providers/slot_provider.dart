import 'package:flutter/material.dart';

class SlotProvider extends ChangeNotifier {
  int _counter = 1;
  final Map<int, bool> _clickedSlots = {};

  int get counter => _counter;

  bool isClicked(int slotId) => _clickedSlots[slotId] ?? false;

  bool hasAnyBooking() {
    return _clickedSlots.containsValue(true);
  }

  void increment() {
    if(_counter <3)
    {
    _counter++;
    _clickedSlots.clear();
    notifyListeners();
    }
  }

  void decrement() {
    if (_counter > 1) {
      _counter--;
      _clickedSlots.clear();
      notifyListeners();
    }
  }

  void changeClicked(int slotId) {
    // If already booked, unbook it
    if (_clickedSlots[slotId] == true) {
      _clickedSlots[slotId] = false;
    }
     else {
      // Clear all other bookings (only one allowed at a time)
      _clickedSlots.clear();
      _clickedSlots[slotId] = true;
    }
    notifyListeners();
  }
}
