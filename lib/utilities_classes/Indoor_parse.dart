import 'dart:convert';
import 'package:login/models/Indoor.dart';
class IndoorParse 
{
  static List<Indoor> parse(String jsonString)
  {
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) =>Indoor.fromJson(json as Map<String,dynamic>)).toList();
  }
}