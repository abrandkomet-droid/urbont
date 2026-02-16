import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/app_card.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Welcome to Mr&Ms Limo',
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'I am a...',
              style: URBONTTypography.h1,
            ),
            const SizedBox(height: URBONTSpacing.sm),
            Text(
              'Select your role to continue',
              style: URBONTTypography.body.copyWith(
                color: URBONTColors.textSecondary,
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Passenger Card
            AppCard(
              onTap: () => context.go('/passenger/sign-in'),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          URBONTColors.accent,
                          URBONTColors.accent.withOpacity(0.7),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  Text('Passenger', style: URBONTTypography.h2),
                  const SizedBox(height: URBONTSpacing.sm),
                  Text(
                    'Book premium rides with professional chauffeurs',
                    style: URBONTTypography.body.copyWith(
                      color: URBONTColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  const Icon(
                    Icons.arrow_forward,
                    color: URBONTColors.accent,
                  ),
                ],
              ),
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            // Driver Card
            AppCard(
              onTap: () => context.go('/driver/sign-in'),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          URBONTColors.primary,
                          URBONTColors.primary.withOpacity(0.7),
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.directions_car,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  Text('Driver', style: URBONTTypography.h2),
                  const SizedBox(height: URBONTSpacing.sm),
                  Text(
                    'Join our network of professional chauffeurs',
                    style: URBONTTypography.body.copyWith(
                      color: URBONTColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  const Icon(
                    Icons.arrow_forward,
                    color: URBONTColors.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
