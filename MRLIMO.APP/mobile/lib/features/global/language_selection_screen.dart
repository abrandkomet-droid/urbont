import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/app_card.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});
  
  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String? _selectedLanguage;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Select Language',
        showBackButton: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your preferred language',
              style: URBONTTypography.h2,
            ),
            const SizedBox(height: URBONTSpacing.sm),
            Text(
              'You can change this later in settings',
              style: URBONTTypography.body.copyWith(
                color: URBONTColors.textSecondary,
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // English
            AppCard(
              onTap: () {
                setState(() => _selectedLanguage = 'en');
                Future.delayed(const Duration(milliseconds: 300), () {
                  context.go('/role-selection');
                });
              },
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _selectedLanguage == 'en'
                          ? URBONTColors.accent.withOpacity(0.1)
                          : URBONTColors.surface,
                      borderRadius: BorderRadius.circular(URBONTRadius.md),
                    ),
                    child: Center(
                      child: Text(
                        '🇺🇸',
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('English', style: URBONTTypography.h3),
                        const SizedBox(height: 4),
                        Text('United States', style: URBONTTypography.caption),
                      ],
                    ),
                  ),
                  if (_selectedLanguage == 'en')
                    const Icon(Icons.check_circle, color: URBONTColors.accent),
                ],
              ),
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Spanish
            AppCard(
              onTap: () {
                setState(() => _selectedLanguage = 'es');
                Future.delayed(const Duration(milliseconds: 300), () {
                  context.go('/role-selection');
                });
              },
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _selectedLanguage == 'es'
                          ? URBONTColors.accent.withOpacity(0.1)
                          : URBONTColors.surface,
                      borderRadius: BorderRadius.circular(URBONTRadius.md),
                    ),
                    child: Center(
                      child: Text(
                        '🇪🇸',
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Español', style: URBONTTypography.h3),
                        const SizedBox(height: 4),
                        Text('Spanish', style: URBONTTypography.caption),
                      ],
                    ),
                  ),
                  if (_selectedLanguage == 'es')
                    const Icon(Icons.check_circle, color: URBONTColors.accent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
