import 'package:flutter/material.dart';

class IntroProvider with ChangeNotifier {
  int currentPage = 0;

  void setPage(int page) {
    currentPage = page;
    notifyListeners();
  }

  void nextPage(PageController controller, int totalPages) {
    if (currentPage < totalPages - 1) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}
