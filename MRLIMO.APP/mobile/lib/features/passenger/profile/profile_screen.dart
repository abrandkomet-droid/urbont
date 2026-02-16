import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/URBONT_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../core/services/URBONT_auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Profile',
        showBackButton: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Profile Header
          AppCard(
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: URBONTColors.accent.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, size: 40, color: URBONTColors.accent),
                ),
                const SizedBox(width: URBONTSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('John Doe', style: URBONTTypography.h2),
                      const SizedBox(height: 4),
                      Text('john.doe@example.com', style: URBONTTypography.caption),
                      const SizedBox(height: 4),
                      Text('+1 (555) 123-4567', style: URBONTTypography.caption),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: URBONTColors.accent),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Account Section
          Text('Account', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          _buildMenuItem(
            icon: Icons.stars,
            title: 'Loyalty Tokens',
            subtitle: '14 tokens available',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.favorite_outline,
            title: 'Favorite Drivers',
            subtitle: '3 favorites',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.share,
            title: 'Referral Code',
            subtitle: 'JOHN2024',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.people_outline,
            title: 'Trusted Contacts',
            subtitle: '2 contacts',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.payment,
            title: 'Payment Methods',
            subtitle: '2 cards',
            onTap: () {},
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Settings Section
          Text('Settings', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          _buildMenuItem(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.language,
            title: 'Language',
            subtitle: 'English',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy',
            onTap: () {},
          ),
          _buildMenuItem(
            icon: Icons.description_outlined,
            title: 'Terms & Conditions',
            onTap: () {},
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Sign Out Button
          PrimaryButton(
            label: 'Sign Out',
            onPressed: () async {
              await URBONTAuthService().signOut();
              if (context.mounted) {
                context.go('/role-selection');
              }
            },
          ),
          const SizedBox(height: URBONTSpacing.sm),
          Center(
            child: Text(
              'Version 1.0.0',
              style: URBONTTypography.caption.copyWith(
                color: URBONTColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: URBONTColors.accent),
          const SizedBox(width: URBONTSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: URBONTTypography.body),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(subtitle, style: URBONTTypography.caption),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
        ],
      ),
    );
  }
}
