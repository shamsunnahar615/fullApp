import 'dart:async';
import 'package:flutter/material.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController controller = PageController();
  int currentPage = 0;
  Timer? timer;

  OnboardingViewModel() {
    startAutoScroll();
  }

  void startAutoScroll() {
    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      currentPage++;
      if (currentPage > 2) currentPage = 0;

      controller.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  void onPageChanged(int index) {
    currentPage = index;
    notifyListeners();
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }
}
