import 'package:flutter/material.dart';
import 'package:anyfeast_onboarding/widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageData> _pages = [
    OnboardingPageData(
      title: 'Cooking made simple,\npersonalised for you',
      subtitle: 'Discover delicious recipes and meal kits tailored to your taste',
      imagePath: 'assets/images/welcome_illustration.png',
      buttonText: 'Next',
    ),
    OnboardingPageData(
      title: 'What makes AnyFeast special',
      subtitle: '',
      features: [
        OnboardingFeature(
          icon: Icons.restaurant,
          title: 'Personalised recipes',
          description: 'Based on your taste preferences',
        ),
        OnboardingFeature(
          icon: Icons.calendar_today,
          title: 'Smart meal planning',
          description: 'Save time with weekly plans',
        ),
        OnboardingFeature(
          icon: Icons.eco,
          title: 'Eco-friendly meal kits',
          description: 'Sustainable cooking solutions',
        ),
      ],
      buttonText: 'Continue',
    ),
    OnboardingPageData(
      title: 'Personalise your experience',
      subtitle: 'Your preferences help us recommend better recipes and meals',
      buttonText: 'Set Preferences',
      secondaryButtonText: 'Skip for now',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32), // Consistent top spacing
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    pageData: _pages[index],
                    onNext: () => _nextPage(),
                    onSkip: () => _skipToHome(),
                    onSetPreferences: () => _setPreferences(),
                    isLastPage: index == _pages.length - 1,
                  );
                },
              ),
            ),
            const SizedBox(height: 32), // Consistent bottom spacing
            _buildPageIndicators(),
            const SizedBox(height: 32), // Final bottom spacing
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _pages.length,
        (index) => _buildPageIndicator(index),
      ),
    );
  }

  Widget _buildPageIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      width: _currentPage == index ? 24.0 : 8.0,
      height: _currentPage == index ? 8.0 : 8.0,
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.orange : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4.0),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _skipToHome() {
    Navigator.pushReplacementNamed(context, '/home');
  }

  void _setPreferences() {
    Navigator.pushReplacementNamed(context, '/preferences');
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPageData {
  final String title;
  final String subtitle;
  final String? imagePath;
  final List<OnboardingFeature>? features;
  final String buttonText;
  final String? secondaryButtonText;

  OnboardingPageData({
    required this.title,
    required this.subtitle,
    this.imagePath,
    this.features,
    required this.buttonText,
    this.secondaryButtonText,
  });
}

class OnboardingFeature {
  final IconData icon;
  final String title;
  final String description;

  OnboardingFeature({
    required this.icon,
    required this.title,
    required this.description,
  });
}
