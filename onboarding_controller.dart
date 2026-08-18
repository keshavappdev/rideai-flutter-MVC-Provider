import 'package:flutter/material.dart';

class OnboardingSlide {
  final String title;
  final String description;
  final IconData icon;

  OnboardingSlide({required this.title, required this.description, required this.icon});
}

class OnboardingController extends ChangeNotifier {
  int _currentPage = 0;

  int get currentPage => _currentPage;

  final List<OnboardingSlide> slides = [
    OnboardingSlide(
      title: 'Ride Smarter with AI',
      description: 'RideAI analyzes your trips and helps you pick the best rides, every time.',
      icon: Icons.auto_awesome_rounded,
    ),
    OnboardingSlide(
      title: 'Book in Seconds',
      description: 'Choose your destination, compare ride options, and confirm — all in a few taps.',
      icon: Icons.bolt_rounded,
    ),
    OnboardingSlide(
      title: 'Your Personal Trip Assistant',
      description: 'Ask our AI chatbot about your spending, favorite routes, and ride insights anytime.',
      icon: Icons.chat_bubble_rounded,
    ),
  ];

  void setPage(int index) {
    _currentPage = index;
    notifyListeners();
  }

  bool get isLastPage => _currentPage == slides.length - 1;
}