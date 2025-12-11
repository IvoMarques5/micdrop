import 'package:flutter/material.dart';

//estado da aplicação
class MyAppState extends ChangeNotifier {
  var currentPage = 0;

  void setPage(int index) {
    currentPage = index;
    notifyListeners();
  }
}