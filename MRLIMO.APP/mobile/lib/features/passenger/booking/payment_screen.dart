import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/URBONT_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_card.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;
  
  const PaymentScreen({
    required this.bookingData,
    super.key,
  });
  
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _paymentMethod = 'card';
  bool _useTokens = false;
  int _tokensToRedeem = 0;
  final int _availableTokens = 14; // TODO: Fetch from Supabase
  
  double get _baseFare {
    switch (widget.bookingData['vehicleType']) {
      case 'economy':
        return 45.0;
      case 'business':
        return 65.0;
      case 'suv':
        return 85.0;
      case 'van':
        return 105.0;
      default:
        return 45.0;
    }
  }
  
  double get _tax => _baseFare * 0.08; // 8% tax
  double get _tokenDiscount => _tokensToRedeem * 2.5; // $2.50 per token
  double get _total => _baseFare + _tax - _tokenDiscount;
  
  void _confirmBooking() {
    // TODO: Submit booking to Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking confirmed! Finding your driver...')),
    );
    
    // Navigate to ride in progress
    context.go('/passenger/home');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Payment',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Price Breakdown
          Text('Price Breakdown', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: Column(
              children: [
                _buildPriceRow('Base Fare', '\$${_baseFare.toStringAsFixed(2)}'),
                const Divider(height: 24),
                _buildPriceRow('Tax (8%)', '\$${_tax.toStringAsFixed(2)}'),
                if (_useTokens && _tokensToRedeem > 0) ...[
                  const Divider(height: 24),
                  _buildPriceRow(
                    'Token Discount',
                    '-\$${_tokenDiscount.toStringAsFixed(2)}',
                    color: URBONTColors.success,
                  ),
                ],
                const Divider(height: 24),
                _buildPriceRow(
                  'Total',
                  '\$${_total.toStringAsFixed(2)}',
                  isTotal: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Loyalty Tokens
          Text('Loyalty Tokens', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text('Use Loyalty Tokens', style: URBONTTypography.body),
                  subtitle: Text(
                    'You have $_availableTokens tokens available',
                    style: URBONTTypography.caption,
                  ),
                  value: _useTokens,
                  onChanged: (value) => setState(() {
                    _useTokens = value;
                    if (!value) _tokensToRedeem = 0;
                  }),
                  activeColor: URBONTColors.accent,
                ),
                
                if (_useTokens) ...[
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(URBONTSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tokens to redeem', style: URBONTTypography.label),
                        const SizedBox(height: URBONTSpacing.sm),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: _tokensToRedeem > 0
                                      ? () => setState(() => _tokensToRedeem--)
                                      : null,
                                  color: URBONTColors.accent,
                                ),
                                Text('$_tokensToRedeem', style: URBONTTypography.h2),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline),
                                  onPressed: _tokensToRedeem < _availableTokens
                                      ? () => setState(() => _tokensToRedeem++)
                                      : null,
                                  color: URBONTColors.accent,
                                ),
                              ],
                            ),
                            Text(
                              '-\$${_tokenDiscount.toStringAsFixed(2)}',
                              style: URBONTTypography.h3.copyWith(
                                color: URBONTColors.success,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: URBONTSpacing.sm),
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
                ],
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Payment Method
          Text('Payment Method', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: Column(
              children: [
                RadioListTile(
                  title: Text('Credit Card', style: URBONTTypography.body),
                  subtitle: Text('•••• 4242', style: URBONTTypography.caption),
                  value: 'card',
                  groupValue: _paymentMethod,
                  onChanged: (value) => setState(() => _paymentMethod = value!),
                  activeColor: URBONTColors.accent,
                ),
                const Divider(height: 1),
                RadioListTile(
                  title: Text('Cash', style: URBONTTypography.body),
                  subtitle: Text('Pay driver directly', style: URBONTTypography.caption),
                  value: 'cash',
                  groupValue: _paymentMethod,
                  onChanged: (value) => setState(() => _paymentMethod = value!),
                  activeColor: URBONTColors.accent,
                ),
                const Divider(height: 1),
                RadioListTile(
                  title: Text('PayPal', style: URBONTTypography.body),
                  subtitle: Text('user@example.com', style: URBONTTypography.caption),
                  value: 'paypal',
                  groupValue: _paymentMethod,
                  onChanged: (value) => setState(() => _paymentMethod = value!),
                  activeColor: URBONTColors.accent,
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Trip Summary
          Text('Trip Summary', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryRow(
                  Icons.route,
                  'Route',
                  '${widget.bookingData['pickupLocation']?.formattedAddress ?? 'N/A'} → ${widget.bookingData['dropoffLocation']?.formattedAddress ?? 'N/A'}',
                ),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(
                  Icons.access_time,
                  'Pickup Time',
                  '${widget.bookingData['pickupDate']?.month}/${widget.bookingData['pickupDate']?.day} at ${widget.bookingData['pickupTime']?.hour}:${widget.bookingData['pickupTime']?.minute.toString().padLeft(2, '0')}',
                ),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(
                  Icons.person,
                  'Passengers',
                  '${widget.bookingData['passengers']} passenger(s)',
                ),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(
                  Icons.luggage,
                  'Luggage',
                  '${widget.bookingData['luggage']} bag(s)',
                ),
                const SizedBox(height: URBONTSpacing.sm),
                _buildSummaryRow(
                  Icons.directions_car,
                  'Vehicle',
                  widget.bookingData['vehicleType'].toString().toUpperCase(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [URBONTShadows.lg],
        ),
        child: SafeArea(
          child: PrimaryButton(
            label: 'Confirm Booking - \$${_total.toStringAsFixed(2)}',
            onPressed: _confirmBooking,
          ),
        ),
      ),
    );
  }
  
  Widget _buildPriceRow(String label, String amount, {Color? color, bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? URBONTTypography.h3
              : URBONTTypography.body,
        ),
        Text(
          amount,
          style: (isTotal ? URBONTTypography.h2 : URBONTTypography.h3).copyWith(
            color: color ?? (isTotal ? URBONTColors.accent : URBONTColors.textPrimary),
          ),
        ),
      ],
    );
  }
  
  Widget _buildSummaryRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: URBONTColors.accent),
        const SizedBox(width: URBONTSpacing.sm),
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
