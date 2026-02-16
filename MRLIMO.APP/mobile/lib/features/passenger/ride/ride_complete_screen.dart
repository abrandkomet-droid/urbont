import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../../../shared/widgets/app_card.dart';

class RideCompleteScreen extends StatefulWidget {
  final String rideId;
  
  const RideCompleteScreen({
    required this.rideId,
    super.key,
  });
  
  @override
  State<RideCompleteScreen> createState() => _RideCompleteScreenState();
}

class _RideCompleteScreenState extends State<RideCompleteScreen> {
  int _rating = 0;
  double _tip = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Rate Your Ride',
        showBackButton: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.lg),
        children: [
          // Success Icon
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: URBONTColors.success.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: URBONTColors.success,
                size: 48,
              ),
            ),
          ),
          const SizedBox(height: URBONTSpacing.md),
          
          Text(
            'Trip Completed!',
            style: URBONTTypography.h1,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          Text(
            'Thank you for riding with URBONT',
            style: URBONTTypography.body.copyWith(
              color: URBONTColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Rating
          AppCard(
            child: Column(
              children: [
                Text('How was your ride?', style: URBONTTypography.h3),
                const SizedBox(height: URBONTSpacing.md),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      icon: Icon(
                        index < _rating ? Icons.star : Icons.star_border,
                        size: 40,
                        color: URBONTColors.warning,
                      ),
                      onPressed: () => setState(() => _rating = index + 1),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Tip
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Add a Tip', style: URBONTTypography.h3),
                const SizedBox(height: URBONTSpacing.md),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$0', style: URBONTTypography.caption),
                    Text(
                      '\$${_tip.toStringAsFixed(0)}',
                      style: URBONTTypography.h2.copyWith(
                        color: URBONTColors.accent,
                      ),
                    ),
                    Text('\$20', style: URBONTTypography.caption),
                  ],
                ),
                Slider(
                  value: _tip,
                  min: 0,
                  max: 20,
                  divisions: 20,
                  activeColor: URBONTColors.accent,
                  onChanged: (value) => setState(() => _tip = value),
                ),
                
                const SizedBox(height: URBONTSpacing.sm),
                Wrap(
                  spacing: 8,
                  children: [
                    _buildTipChip(5),
                    _buildTipChip(10),
                    _buildTipChip(15),
                    _buildTipChip(20),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Trip Summary
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Trip Summary', style: URBONTTypography.h3),
                const SizedBox(height: URBONTSpacing.md),
                
                _buildSummaryRow('Fare', '\$45.00'),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow('Tax', '\$3.60'),
                const SizedBox(height: URBONTSpacing.sm),
                if (_tip > 0)
                  _buildSummaryRow('Tip', '\$${_tip.toStringAsFixed(2)}'),
                if (_tip > 0) const SizedBox(height: URBONTSpacing.sm),
                const Divider(),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(
                  'Total',
                  '\$${(48.60 + _tip).toStringAsFixed(2)}',
                  isTotal: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          // Actions
          PrimaryButton(
            label: 'Submit Rating',
            onPressed: () {
              // TODO: Submit rating and tip
              context.go('/passenger/home');
            },
          ),
          const SizedBox(height: URBONTSpacing.sm),
          SecondaryButton(
            label: 'View Receipt',
            icon: Icons.receipt,
            onPressed: () {
              // TODO: Show receipt
            },
          ),
          const SizedBox(height: URBONTSpacing.sm),
          SecondaryButton(
            label: 'Book Again',
            icon: Icons.refresh,
            onPressed: () {
              context.push('/passenger/booking');
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildTipChip(int amount) {
    return ChoiceChip(
      label: Text('\$$amount'),
      selected: _tip == amount.toDouble(),
      onSelected: (selected) {
        if (selected) setState(() => _tip = amount.toDouble());
      },
      selectedColor: URBONTColors.accent,
      labelStyle: TextStyle(
        color: _tip == amount.toDouble() ? Colors.white : URBONTColors.textPrimary,
      ),
    );
  }
  
  Widget _buildSummaryRow(String label, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal ? URBONTTypography.h3 : URBONTTypography.body,
        ),
        Text(
          amount,
          style: (isTotal ? URBONTTypography.h2 : URBONTTypography.h3).copyWith(
            color: isTotal ? URBONTColors.accent : URBONTColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
