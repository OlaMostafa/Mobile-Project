import 'package:flutter/material.dart';

class QuantityProvider extends ChangeNotifier{
  int _currentNumber = 1;
  List<double> _baseIngredientsAmounts = [];
  int get currentNumber => _currentNumber;
  //set initial ingredient amount
  void setBaseIngredientAmounts(List <double> amounts){
    _baseIngredientsAmounts = amounts;
    notifyListeners();
  }
  // Update ingredient amounts based on the quantity
  List <String> get updateIngredientAmounts{
    return _baseIngredientsAmounts
    .map<String>((amount) =>(amount * _currentNumber).toStringAsFixed(1))
    .toList();
  }
  // increase serving
  void increaseQuantity(){
    _currentNumber++;
    notifyListeners();
  }
  // decrease serving
  void decreaseQuantity(){
    if(_currentNumber > 1){
      _currentNumber--;
      notifyListeners();
    }
    
  }
}