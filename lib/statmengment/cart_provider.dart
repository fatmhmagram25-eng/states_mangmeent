import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  int _count = 0;
  int get Count => _count;
  int _total = 0;
  int get Total => _total;
  String _condection = "the user logouted"; 
  String get Condection => _condection;
  void changeCondection(String newCondection) { 
    _condection = newCondection;
    notifyListeners();


  
  }




  void increment() {
    _count++;
    _total = _count * 100;
    notifyListeners();
  }

  void decrement() {
    _count--;
    _total = _count * 100;
    notifyListeners();
  }
}
