import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class AcademyScreen extends StatelessWidget {
  const AcademyScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Mock data (TODO: Fetch from Supabase)
    const int currentXP = 750;
    const int nextLevelXP = 1000;
    const int currentLevel = 2;
    const String levelName = 'Gold';
    
    final modules = [
      {
        'title': 'Customer Service Basics',
        'description': 'Learn how to provide excellent service',
        'xp': 50,
        'completed': true,
      },
      {
        'title': 'Navigation Mastery',
        'description': 'Master efficient routing and navigation',
        'xp': 75,
        'completed': true,
      },
      {
        'title': 'Safety Protocols',
        'description': 'Essential safety guidelines for drivers',
        'xp': 100,
        'completed': false,
      },
      {
        'title': 'Language Basics (English)',
        'description': 'Common phrases for English-speaking passengers',
        'xp': 50,
        'completed': false,
      },
      {
        'title': 'Language Basics (Spanish)',
        'description': 'Common phrases for Spanish-speaking passengers',
        'xp': 50,
        'completed': false,
      },
      {
        'title': 'Vehicle Maintenance',
        'description': 'Keep your vehicle in top condition',
        'xp': 75,
        'completed': false,
      },
    ];
    
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Academy',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Level Card
          AppCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Level $currentLevel', style: URBONTTypography.h2),
                        Text(levelName, style: URBONTTypography.body),
                      ],
                    ),
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: URBONTColors.warning.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.military_tech,
                        color: URBONTColors.warning,
                        size: 32,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: URBONTSpacing.lg),
                
                // XP Progress
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('$currentXP XP', style: URBONTTypography.caption),
                        Text('$nextLevelXP XP', style: URBONTTypography.caption),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.sm),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(URBONTRadius.full),
                      child: LinearProgressIndicator(
                        value: currentXP / nextLevelXP,
                        minHeight: 8,
                        backgroundColor: URBONTColors.surface,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          URBONTColors.accent,
                        ),
                      ),
                    ),
                    const SizedBox(height: URBONTSpacing.sm),
                    Text(
                      '${nextLevelXP - currentXP} XP to Level ${currentLevel + 1}',
                      style: URBONTTypography.caption.copyWith(
                        color: URBONTColors.accent,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Modules
          Text('Training Modules', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          ...modules.map((module) => Padding(
            padding: const EdgeInsets.only(bottom: URBONTSpacing.sm),
            child: AppCard(
              onTap: () {
                // TODO: Navigate to module detail
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Open ${module['title']} (TODO: Implement)')),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: (module['completed'] as bool)
                          ? URBONTColors.success.withOpacity(0.1)
                          : URBONTColors.accent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(URBONTRadius.md),
                    ),
                    child: Icon(
                      (module['completed'] as bool)
                          ? Icons.check_circle
                          : Icons.play_circle_outline,
                      color: (module['completed'] as bool)
                          ? URBONTColors.success
                          : URBONTColors.accent,
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(module['title'] as String, style: URBONTTypography.label),
                        Text(
                          module['description'] as String,
                          style: URBONTTypography.caption,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, color: URBONTColors.warning, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            '+${module['xp']} XP',
                            style: URBONTTypography.caption.copyWith(
                              color: URBONTColors.warning,
                            ),
                          ),
                        ],
                      ),
                      if (module['completed'] as bool)
                        Text(
                          'Completed',
                          style: URBONTTypography.caption.copyWith(
                            color: URBONTColors.success,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
