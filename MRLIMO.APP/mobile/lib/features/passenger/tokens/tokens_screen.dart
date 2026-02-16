import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class TokensScreen extends StatelessWidget {
  const TokensScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    // TODO: Fetch from Supabase
    const int tokenBalance = 14;
    
    final transactions = [
      {'date': 'Feb 14, 2026', 'description': 'Ride completed', 'amount': +2},
      {'date': 'Feb 12, 2026', 'description': 'Redeemed tokens', 'amount': -5},
      {'date': 'Feb 10, 2026', 'description': 'Referral bonus', 'amount': +10},
      {'date': 'Feb 8, 2026', 'description': 'Ride completed', 'amount': +2},
      {'date': 'Feb 5, 2026', 'description': 'Welcome bonus', 'amount': +5},
    ];
    
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Loyalty Tokens',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Balance Card
          AppCard(
            child: Column(
              children: [
                Text('Your Balance', style: URBONTTypography.caption),
                const SizedBox(height: URBONTSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.stars, color: URBONTColors.warning, size: 32),
                    const SizedBox(width: URBONTSpacing.sm),
                    Text(
                      '$tokenBalance',
                      style: URBONTTypography.h1.copyWith(
                        color: URBONTColors.accent,
                      ),
                    ),
                    const SizedBox(width: URBONTSpacing.sm),
                    Text('Tokens', style: URBONTTypography.h3),
                  ],
                ),
                const SizedBox(height: URBONTSpacing.md),
                Container(
                  padding: const EdgeInsets.all(URBONTSpacing.sm),
                  decoration: BoxDecoration(
                    color: URBONTColors.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(URBONTRadius.sm),
                  ),
                  child: Text(
                    'Each token = \$2.50 discount',
                    style: URBONTTypography.caption.copyWith(
                      color: URBONTColors.accent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Transaction History
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Transaction History', style: URBONTTypography.h3),
            ],
          ),
          const SizedBox(height: URBONTSpacing.md),
          
          ...transactions.map((transaction) => Padding(
            padding: const EdgeInsets.only(bottom: URBONTSpacing.sm),
            child: AppCard(
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: (transaction['amount'] as int) > 0
                          ? URBONTColors.success.withOpacity(0.1)
                          : URBONTColors.error.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      (transaction['amount'] as int) > 0
                          ? Icons.add
                          : Icons.remove,
                      color: (transaction['amount'] as int) > 0
                          ? URBONTColors.success
                          : URBONTColors.error,
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction['description'] as String,
                          style: URBONTTypography.body,
                        ),
                        Text(
                          transaction['date'] as String,
                          style: URBONTTypography.caption,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${(transaction['amount'] as int) > 0 ? '+' : ''}${transaction['amount']}',
                    style: URBONTTypography.h3.copyWith(
                      color: (transaction['amount'] as int) > 0
                          ? URBONTColors.success
                          : URBONTColors.error,
                    ),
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
