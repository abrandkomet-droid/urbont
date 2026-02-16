import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/primary_button.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});
  
  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  // TODO: Fetch from Supabase
  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'id': '1',
      'type': 'card',
      'last4': '4242',
      'brand': 'Visa',
      'isDefault': true,
    },
    {
      'id': '2',
      'type': 'card',
      'last4': '5555',
      'brand': 'Mastercard',
      'isDefault': false,
    },
  ];
  
  void _setDefault(String id) {
    setState(() {
      for (var method in _paymentMethods) {
        method['isDefault'] = method['id'] == id;
      }
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Default payment method updated')),
    );
  }
  
  void _deletePaymentMethod(String id) {
    setState(() {
      _paymentMethods.removeWhere((method) => method['id'] == id);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment method removed')),
    );
  }
  
  void _addPaymentMethod() {
    // TODO: Implement add payment method
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add payment method (TODO: Implement)')),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Payment Methods',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Payment Methods List
          ..._paymentMethods.map((method) => Padding(
            padding: const EdgeInsets.only(bottom: URBONTSpacing.sm),
            child: AppCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: URBONTColors.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(URBONTRadius.sm),
                        ),
                        child: const Icon(
                          Icons.credit_card,
                          color: URBONTColors.accent,
                        ),
                      ),
                      const SizedBox(width: URBONTSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${method['brand']} •••• ${method['last4']}',
                              style: URBONTTypography.label,
                            ),
                            if (method['isDefault'])
                              Text(
                                'Default',
                                style: URBONTTypography.caption.copyWith(
                                  color: URBONTColors.success,
                                ),
                              ),
                          ],
                        ),
                      ),
                      PopupMenuButton(
                        itemBuilder: (context) => [
                          if (!method['isDefault'])
                            PopupMenuItem(
                              child: const Text('Set as Default'),
                              onTap: () => _setDefault(method['id']),
                            ),
                          PopupMenuItem(
                            child: const Text('Delete'),
                            onTap: () => _deletePaymentMethod(method['id']),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )),
          
          const SizedBox(height: URBONTSpacing.md),
          
          // Add New Card Button
          PrimaryButton(
            label: 'Add New Card',
            icon: Icons.add,
            onPressed: _addPaymentMethod,
          ),
        ],
      ),
    );
  }
}
