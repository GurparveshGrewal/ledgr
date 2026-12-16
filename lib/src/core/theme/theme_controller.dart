import 'package:flutter/foundation.dart';

class ThemeController extends ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  void setDarkMode(bool value) {
    if (value == _isDark) return; // avoiding unnecessary rebuilds
    _isDark = value;
    notifyListeners();
  }
}
