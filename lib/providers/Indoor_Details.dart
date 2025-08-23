import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:login/models/Indoor.dart';
import 'package:login/utilities_classes/Indoor_parse.dart';

class IndoorDetails extends ChangeNotifier
{
  List<Indoor> _indoorData = [];
  List<Indoor> get indoorData => _indoorData;

  Future<void> getIndoorDetails(BuildContext context) async
  {
    try {

      final indoorString = await rootBundle.loadString('assets/data/indoor.json');
      final indoorFetch = IndoorParse.parse(indoorString);

      _indoorData = indoorFetch;
      notifyListeners();
      
    } catch (e) {
      debugPrint("Error Loading Data $e");
    }
  }
}