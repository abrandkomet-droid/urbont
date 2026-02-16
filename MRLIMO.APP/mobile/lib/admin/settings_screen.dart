import 'package:flutter/material.dart';
import '../../core/theme/urbont_colors.dart';
import '../../core/theme/urbont_typography.dart';
import '../../core/theme/urbont_spacing.dart';
import '../../shared/widgets/urbont_app_bar.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_input.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Pricing Rules
  final _baseFareController = TextEditingController(text: '5.00');
  final _perKmController = TextEditingController(text: '1.50');
  final _perMinuteController = TextEditingController(text: '0.50');
  final _airportSurchargeController = TextEditingController(text: '15');
  
  // Token Economy
  final _tokenValueController = TextEditingController(text: '2.50');
  final _tokensPerRideController = TextEditingController(text: '1');
  
  // Membership Plans
  final List<Map<String, dynamic>> _membershipPlans = [
    {
      'id': '1',
      'name': 'Silver',
      'price': 9.99,
      'benefits': ['5% discount', '1 free ride/month'],
      'isActive': true,
    },
    {
      'id': '2',
      'name': 'Gold',
      'price': 19.99,
      'benefits': ['10% discount', '2 free rides/month', 'Priority support'],
      'isActive': true,
    },
    {
      'id': '3',
      'name': 'Platinum',
      'price': 29.99,
      'benefits': ['15% discount', '4 free rides/month', 'Priority support', 'Airport lounge access'],
      'isActive': false,
    },
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'System Settings',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(URBONTSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pricing Rules
            Text('Pricing Rules', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.md),
            AppCard(
              child: Padding(
                padding: const EdgeInsets.all(URBONTSpacing.lg),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: AppInput(
                            controller: _baseFareController,
                            label: 'Base Fare (\$)',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: URBONTSpacing.md),
                        Expanded(
                          child: AppInput(
                            controller: _perKmController,
                            label: 'Per Km (\$)',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: AppInput(
                            controller: _perMinuteController,
                            label: 'Per Minute (\$)',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: URBONTSpacing.md),
                        Expanded(
                          child: AppInput(
                            controller: _airportSurchargeController,
                            label: 'Airport Surcharge (%)',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.md),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: _savePricingRules,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: URBONTColors.accent,
                        ),
                        child: const Text('Save Pricing Rules'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Token Economy
            Text('Token Economy', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.md),
            AppCard(
              child: Padding(
                padding: const EdgeInsets.all(URBONTSpacing.lg),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: AppInput(
                            controller: _tokenValueController,
                            label: 'Value per Token (\$)',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: URBONTSpacing.md),
                        Expanded(
                          child: AppInput(
                            controller: _tokensPerRideController,
                            label: 'Tokens Earned per Ride',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.md),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: _saveTokenEconomy,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: URBONTColors.accent,
                        ),
                        child: const Text('Save Token Settings'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Membership Plans
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Membership Plans', style: URBONTTypography.h2),
                ElevatedButton.icon(
                  onPressed: _addMembershipPlan,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Plan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: URBONTColors.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            ..._membershipPlans.map((plan) => Padding(
              padding: const EdgeInsets.only(bottom: URBONTSpacing.md),
              child: AppCard(
                child: Padding(
                  padding: const EdgeInsets.all(URBONTSpacing.lg),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  plan['name'],
                                  style: URBONTTypography.h3,
                                ),
                                const SizedBox(width: URBONTSpacing.sm),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: URBONTSpacing.sm,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: plan['isActive']
                                        ? URBONTColors.success.withOpacity(0.1)
                                        : URBONTColors.textSecondary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(URBONTRadius.sm),
                                  ),
                                  child: Text(
                                    plan['isActive'] ? 'Active' : 'Inactive',
                                    style: URBONTTypography.caption.copyWith(
                                      color: plan['isActive']
                                          ? URBONTColors.success
                                          : URBONTColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: URBONTSpacing.sm),
                            Text(
                              '\$${plan['price'].toStringAsFixed(2)}/month',
                              style: URBONTTypography.h3.copyWith(
                                color: URBONTColors.accent,
                              ),
                            ),
                            const SizedBox(height: URBONTSpacing.sm),
                            ...((plan['benefits'] as List).map((benefit) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                children: [
                                  const Icon(Icons.check_circle, size: 16, color: URBONTColors.success),
                                  const SizedBox(width: 4),
                                  Text(benefit, style: URBONTTypography.body),
                                ],
                              ),
                            ))),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Switch(
                            value: plan['isActive'],
                            onChanged: (value) {
                              setState(() {
                                plan['isActive'] = value;
                              });
                            },
                            activeColor: URBONTColors.success,
                          ),
                          const SizedBox(height: URBONTSpacing.sm),
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _editMembershipPlan(plan),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            color: URBONTColors.error,
                            onPressed: () => _deleteMembershipPlan(plan),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
  
  void _savePricingRules() {
    // TODO: Update Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pricing rules saved')),
    );
  }
  
  void _saveTokenEconomy() {
    // TODO: Update Supabase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Token settings saved')),
    );
  }
  
  void _addMembershipPlan() {
    // TODO: Show dialog to add new plan
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add membership plan dialog')),
    );
  }
  
  void _editMembershipPlan(Map<String, dynamic> plan) {
    // TODO: Show dialog to edit plan
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit ${plan['name']} plan')),
    );
  }
  
  void _deleteMembershipPlan(Map<String, dynamic> plan) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Plan'),
        content: Text('Delete ${plan['name']} membership plan?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _membershipPlans.remove(plan);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Plan deleted')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: URBONTColors.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _baseFareController.dispose();
    _perKmController.dispose();
    _perMinuteController.dispose();
    _airportSurchargeController.dispose();
    _tokenValueController.dispose();
    _tokensPerRideController.dispose();
    super.dispose();
  }
}
