import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/src/core/theme.dart';

class SakuraController extends ChangeNotifier {

  SakuraTheme _theme;

  SakuraController(this._theme);

  SakuraTheme get theme => _theme;

  void changeTheme(SakuraTheme theme) {
    _theme = theme;
    notifyListeners();
  }
}