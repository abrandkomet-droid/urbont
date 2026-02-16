import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  final List<OnboardingPage> _pages = [
    OnboardingPage(
      icon: Icons.star,
      title: 'Premium Chauffeur Service',
      description: 'Experience luxury transportation with professional drivers and executive vehicles.',
    ),
    OnboardingPage(
      icon: Icons.route,
      title: 'Multiple Trip Types',
      description: 'One-way, round-trip, hourly, airport transfers, and city-to-city rides.',
    ),
    OnboardingPage(
      icon: Icons.translate,
      title: 'Zero Language Barriers',
      description: 'Auto-translated chat, voice messages, and real-time interpreter mode for seamless communication.',
    ),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => context.go('/language-selection'),
                child: Text(
                  'Skip',
                  style: URBONTTypography.label.copyWith(
                    color: URBONTColors.textSecondary,
                  ),
                ),
              ),
            ),
            
            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(URBONTSpacing.xl),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: URBONTColors.accent.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            page.icon,
                            size: 64,
                            color: URBONTColors.accent,
                          ),
                        ),
                        const SizedBox(height: URBONTSpacing.xl),
                        Text(
                          page.title,
                          style: URBONTTypography.h1,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: URBONTSpacing.md),
                        Text(
                          page.description,
                          style: URBONTTypography.body.copyWith(
                            color: URBONTColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Page indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? URBONTColors.accent
                        : URBONTColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Next/Get Started button
            Padding(
              padding: const EdgeInsets.all(URBONTSpacing.md),
              child: PrimaryButton(
                label: _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                onPressed: () {
                  if (_currentPage == _pages.length - 1) {
                    context.go('/language-selection');
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingPage {
  final IconData icon;
  final String title;
  final String description;
  
  OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
  });
}
