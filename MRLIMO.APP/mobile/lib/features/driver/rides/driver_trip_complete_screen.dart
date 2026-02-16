import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_card.dart';

class DriverTripCompleteScreen extends StatefulWidget {
  const DriverTripCompleteScreen({super.key});
  
  @override
  State<DriverTripCompleteScreen> createState() => _DriverTripCompleteScreenState();
}

class _DriverTripCompleteScreenState extends State<DriverTripCompleteScreen> {
  double _tipAmount = 0;
  
  final double _baseFare = 18.50;
  final double _distance = 3.2;
  final String _duration = '15 min';
  
  void _complete() {
    // TODO: Submit to Supabase
    context.go('/driver/home');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Trip Complete',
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
          const SizedBox(height: URBONTSpacing.xl),
          
          // Earnings Card
          AppCard(
            child: Column(
              children: [
                Text('You Earned', style: URBONTTypography.caption),
                const SizedBox(height: URBONTSpacing.sm),
                Text(
                  '\$${(_baseFare + _tipAmount).toStringAsFixed(2)}',
                  style: URBONTTypography.h1.copyWith(
                    color: URBONTColors.success,
                  ),
                ),
                if (_tipAmount > 0) ...[
                  const SizedBox(height: URBONTSpacing.sm),
                  Text(
                    'Includes \$${_tipAmount.toStringAsFixed(2)} tip',
                    style: URBONTTypography.caption.copyWith(
                      color: URBONTColors.success,
                    ),
                  ),
                ],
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
                
                _buildSummaryRow(Icons.route, 'Distance', '$_distance km'),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(Icons.access_time, 'Duration', _duration),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(Icons.attach_money, 'Base Fare', '\$${_baseFare.toStringAsFixed(2)}'),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Tip (if passenger added)
          if (_tipAmount == 0) ...[
            Text('Did the passenger tip?', style: URBONTTypography.h3),
            const SizedBox(height: URBONTSpacing.md),
            
            Wrap(
              spacing: 8,
              children: [
                _buildTipChip(0),
                _buildTipChip(2),
                _buildTipChip(5),
                _buildTipChip(10),
              ],
            ),
            const SizedBox(height: URBONTSpacing.lg),
          ],
          
          // XP Earned
          Container(
            padding: const EdgeInsets.all(URBONTSpacing.md),
            decoration: BoxDecoration(
              color: URBONTColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(URBONTRadius.md),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: URBONTColors.warning),
                const SizedBox(width: URBONTSpacing.sm),
                Text(
                  '+25 XP Earned',
                  style: URBONTTypography.label.copyWith(
                    color: URBONTColors.accent,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.xl),
          
          PrimaryButton(
            label: 'Done',
            onPressed: _complete,
          ),
        ],
      ),
    );
  }
  
  Widget _buildSummaryRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: URBONTColors.accent),
        const SizedBox(width: URBONTSpacing.sm),
        Text('$label:', style: URBONTTypography.caption),
        const Spacer(),
        Text(value, style: URBONTTypography.body),
      ],
    );
  }
  
  Widget _buildTipChip(double amount) {
    final isSelected = _tipAmount == amount;
    return ChoiceChip(
      label: Text(amount == 0 ? 'No Tip' : '\$$amount'),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) setState(() => _tipAmount = amount);
      },
      selectedColor: URBONTColors.success,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : URBONTColors.textPrimary,
      ),
    );
  }
}
