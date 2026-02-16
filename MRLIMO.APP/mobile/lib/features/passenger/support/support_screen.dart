import 'package:flutter/material.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/URBONT_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Support',
        showBackButton: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Quick Actions
          Text('Quick Actions', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          Row(
            children: [
              Expanded(
                child: _buildQuickActionCard(
                  icon: Icons.help_outline,
                  label: 'Help Center',
                  onTap: () {},
                ),
              ),
              const SizedBox(width: URBONTSpacing.sm),
              Expanded(
                child: _buildQuickActionCard(
                  icon: Icons.phone,
                  label: 'Call Support',
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: URBONTSpacing.sm),
          Row(
            children: [
              Expanded(
                child: _buildQuickActionCard(
                  icon: Icons.email_outlined,
                  label: 'Email Us',
                  onTap: () {},
                ),
              ),
              const SizedBox(width: URBONTSpacing.sm),
              Expanded(
                child: _buildQuickActionCard(
                  icon: Icons.warning_amber,
                  label: 'SOS',
                  color: URBONTColors.error,
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Recent Tickets
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Tickets', style: URBONTTypography.h3),
              TextButton(
                onPressed: () {},
                child: Text(
                  'View All',
                  style: URBONTTypography.label.copyWith(
                    color: URBONTColors.accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: URBONTSpacing.md),
          
          _buildTicketCard(
            title: 'Payment Issue',
            description: 'Double charge on my card',
            status: 'In Progress',
            statusColor: URBONTColors.warning,
            date: 'Feb 14, 2026',
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildTicketCard(
            title: 'Lost Item',
            description: 'Left my phone in the car',
            status: 'Resolved',
            statusColor: URBONTColors.success,
            date: 'Feb 10, 2026',
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // FAQ
          Text('Frequently Asked Questions', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          _buildFAQCard(
            question: 'How do I cancel a ride?',
            answer: 'You can cancel a ride up to 30 minutes before pickup...',
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildFAQCard(
            question: 'What is the cancellation policy?',
            answer: 'Free cancellation up to 30 minutes before pickup...',
          ),
        ],
      ),
    );
  }
  
  Widget _buildQuickActionCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    final actionColor = color ?? URBONTColors.accent;
    
    return AppCard(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 32, color: actionColor),
          const SizedBox(height: URBONTSpacing.sm),
          Text(
            label,
            style: URBONTTypography.caption.copyWith(
              color: actionColor,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
  
  Widget _buildTicketCard({
    required String title,
    required String description,
    required String status,
    required Color statusColor,
    required String date,
  }) {
    return AppCard(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: URBONTTypography.label),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: URBONTSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(URBONTRadius.sm),
                ),
                child: Text(
                  status,
                  style: URBONTTypography.caption.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(description, style: URBONTTypography.body),
          const SizedBox(height: 8),
          Text(
            date,
            style: URBONTTypography.caption.copyWith(
              color: URBONTColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildFAQCard({
    required String question,
    required String answer,
  }) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question, style: URBONTTypography.label),
          const SizedBox(height: 4),
          Text(
            answer,
            style: URBONTTypography.body.copyWith(
              color: URBONTColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
