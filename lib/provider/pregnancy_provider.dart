import 'package:flutter/material.dart';

class PregnancyProvider with ChangeNotifier{
  bool isPregnancy = false;
  bool isPregId = false;

  void enablePregnancyMode({required bool pregValue}){
    isPregnancy = pregValue;
    notifyListeners();
  }

  void checkPregId({required bool pregValue}){
    isPregId = pregValue;
    notifyListeners();
  }


}