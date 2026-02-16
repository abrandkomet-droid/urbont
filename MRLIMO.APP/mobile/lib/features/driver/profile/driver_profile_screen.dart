import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Mock data (TODO: Fetch from Supabase)
    const String driverName = 'John Smith';
    const String email = 'john.smith@example.com';
    const String phone = '+1 (555) 123-4567';
    const double rating = 4.9;
    const int totalTrips = 245;
    const int level = 2;
    const String levelName = 'Gold';
    
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Profile',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Profile Header
          AppCard(
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: URBONTColors.accent.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, color: URBONTColors.accent, size: 40),
                ),
                const SizedBox(height: URBONTSpacing.md),
                Text(driverName, style: URBONTTypography.h2),
                const SizedBox(height: URBONTSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.star, color: URBONTColors.warning, size: 20),
                    const SizedBox(width: 4),
                    Text('$rating', style: URBONTTypography.body),
                    const SizedBox(width: URBONTSpacing.md),
                    const Icon(Icons.directions_car, color: URBONTColors.accent, size: 20),
                    const SizedBox(width: 4),
                    Text('$totalTrips trips', style: URBONTTypography.body),
                  ],
                ),
                const SizedBox(height: URBONTSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: URBONTSpacing.md,
                    vertical: URBONTSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: URBONTColors.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(URBONTRadius.full),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.military_tech, color: URBONTColors.warning, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        'Level $level - $levelName',
                        style: URBONTTypography.caption.copyWith(
                          color: URBONTColors.warning,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Contact Info
          Text('Contact Information', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: Column(
              children: [
                _buildInfoRow(Icons.email, 'Email', email),
                const Divider(height: 24),
                _buildInfoRow(Icons.phone, 'Phone', phone),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Documents
          Text('Documents', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            onTap: () {
              // TODO: Navigate to documents
            },
            child: Row(
              children: [
                const Icon(Icons.description, color: URBONTColors.accent),
                const SizedBox(width: URBONTSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Driver License', style: URBONTTypography.body),
                      Text('Verified', style: URBONTTypography.caption.copyWith(
                        color: URBONTColors.success,
                      )),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.sm),
          
          AppCard(
            onTap: () {
              // TODO: Navigate to vehicle documents
            },
            child: Row(
              children: [
                const Icon(Icons.directions_car, color: URBONTColors.accent),
                const SizedBox(width: URBONTSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Vehicle Documents', style: URBONTTypography.body),
                      Text('Verified', style: URBONTTypography.caption.copyWith(
                        color: URBONTColors.success,
                      )),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Settings
          Text('Settings', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            onTap: () {
              // TODO: Navigate to payment methods
            },
            child: Row(
              children: [
                const Icon(Icons.account_balance, color: URBONTColors.accent),
                const SizedBox(width: URBONTSpacing.md),
                const Expanded(child: Text('Payment Methods')),
                const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.sm),
          
          AppCard(
            onTap: () {
              // TODO: Navigate to notifications
            },
            child: Row(
              children: [
                const Icon(Icons.notifications, color: URBONTColors.accent),
                const SizedBox(width: URBONTSpacing.md),
                const Expanded(child: Text('Notifications')),
                const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.sm),
          
          AppCard(
            onTap: () {
              // TODO: Navigate to language
            },
            child: Row(
              children: [
                const Icon(Icons.language, color: URBONTColors.accent),
                const SizedBox(width: URBONTSpacing.md),
                const Expanded(child: Text('Language')),
                Text('English', style: URBONTTypography.caption),
                const SizedBox(width: URBONTSpacing.sm),
                const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Logout Button
          OutlinedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Sign Out?', style: URBONTTypography.h3),
                  content: Text(
                    'Are you sure you want to sign out?',
                    style: URBONTTypography.body,
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.go('/role-selection');
                      },
                      child: Text(
                        'Sign Out',
                        style: URBONTTypography.label.copyWith(
                          color: URBONTColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: URBONTColors.error,
              side: const BorderSide(color: URBONTColors.error),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: URBONTColors.accent),
        const SizedBox(width: URBONTSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: URBONTTypography.caption),
              Text(value, style: URBONTTypography.body),
            ],
          ),
        ),
      ],
    );
  }
}
