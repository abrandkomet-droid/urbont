import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    // TODO: Fetch from Supabase
    const String referralCode = 'URB-JD2024';
    
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Referral Code',
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(URBONTSpacing.lg),
        children: [
          // Icon
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: URBONTColors.accent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.card_giftcard,
                color: URBONTColors.accent,
                size: 40,
              ),
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          Text(
            'Your Referral Code',
            style: URBONTTypography.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          Text(
            'Share your code and earn 10 tokens for each friend who signs up!',
            style: URBONTTypography.body.copyWith(
              color: URBONTColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Code Display
          Container(
            padding: const EdgeInsets.all(URBONTSpacing.lg),
            decoration: BoxDecoration(
              color: URBONTColors.surface,
              borderRadius: BorderRadius.circular(URBONTRadius.lg),
              border: Border.all(color: URBONTColors.accent, width: 2),
            ),
            child: Center(
              child: Text(
                referralCode,
                style: URBONTTypography.h1.copyWith(
                  color: URBONTColors.accent,
                  letterSpacing: 4,
                ),
              ),
            ),
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Copy Button
          PrimaryButton(
            label: 'Copy Code',
            icon: Icons.copy,
            onPressed: () {
              Clipboard.setData(const ClipboardData(text: referralCode));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Referral code copied!')),
              );
            },
          ),
          const SizedBox(height: URBONTSpacing.sm),
          
          // Share Buttons
          SecondaryButton(
            label: 'Share on WhatsApp',
            icon: Icons.chat,
            onPressed: () {
              // TODO: Share on WhatsApp
            },
          ),
          const SizedBox(height: URBONTSpacing.sm),
          SecondaryButton(
            label: 'Share via Email',
            icon: Icons.email,
            onPressed: () {
              // TODO: Share via Email
            },
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Info Card
          Container(
            padding: const EdgeInsets.all(URBONTSpacing.md),
            decoration: BoxDecoration(
              color: URBONTColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(URBONTRadius.md),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('How it works:', style: URBONTTypography.label),
                const SizedBox(height: URBONTSpacing.sm),
                _buildInfoRow('1. Share your code with friends'),
                _buildInfoRow('2. They sign up using your code'),
                _buildInfoRow('3. You both get 10 tokens!'),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: URBONTColors.success, size: 16),
          const SizedBox(width: URBONTSpacing.sm),
          Text(text, style: URBONTTypography.body),
        ],
      ),
    );
  }
}
