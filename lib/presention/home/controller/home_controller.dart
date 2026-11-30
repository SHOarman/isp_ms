import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey homeKey = GlobalKey();
  final GlobalKey packagesKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  bool _isBn = true;
  int _activeNavIndex = 0;

  bool get isBn => _isBn;
  int get activeNavIndex => _activeNavIndex;

  void toggleLanguage() {
    _isBn = !_isBn;
    notifyListeners();
  }

  void openDrawer() {
    scaffoldKey.currentState?.openEndDrawer();
  }

  void scrollToSection(int index) {
    _activeNavIndex = index;
    notifyListeners();

    final GlobalKey targetKey = switch (index) {
      0 => homeKey,
      1 => packagesKey,
      2 => aboutKey,
      _ => contactKey,
    };

    final context = targetKey.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
        alignment: 0.08,
      );
    }
  }
}
