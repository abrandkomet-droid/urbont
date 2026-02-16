import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../../../shared/widgets/app_input.dart';

class DriverOnboardingStep3 extends StatefulWidget {
  final Map<String, dynamic> previousData;
  final VoidCallback onBack;
  
  const DriverOnboardingStep3({
    required this.previousData,
    required this.onBack,
    super.key,
  });
  
  @override
  State<DriverOnboardingStep3> createState() => _DriverOnboardingStep3State();
}

class _DriverOnboardingStep3State extends State<DriverOnboardingStep3> {
  final _formKey = GlobalKey<FormState>();
  final _licenseNumberController = TextEditingController();
  DateTime? _expiryDate;
  String? _licenseFrontPath;
  String? _licenseBackPath;
  String? _selfiePath;
  bool _agreedToTerms = false;
  bool _isSubmitting = false;
  
  void _uploadLicenseFront() {
    setState(() => _licenseFrontPath = 'mock_front.jpg');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('License front upload (TODO: Implement)')),
    );
  }
  
  void _uploadLicenseBack() {
    setState(() => _licenseBackPath = 'mock_back.jpg');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('License back upload (TODO: Implement)')),
    );
  }
  
  void _uploadSelfie() {
    setState(() => _selfiePath = 'mock_selfie.jpg');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Selfie upload (TODO: Implement)')),
    );
  }
  
  Future<void> _selectExpiryDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );
    
    if (date != null) {
      setState(() => _expiryDate = date);
    }
  }
  
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_expiryDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select license expiry date')),
      );
      return;
    }
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to terms and conditions')),
      );
      return;
    }
    
    setState(() => _isSubmitting = true);
    
    // TODO: Submit to Supabase
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      context.go('/driver/pending-review');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Driver Registration',
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(URBONTSpacing.lg),
          children: [
            // Progress
            Row(
              children: [
                Expanded(child: Container(height: 4, color: URBONTColors.success)),
                Expanded(child: Container(height: 4, color: URBONTColors.success)),
                Expanded(child: Container(height: 4, color: URBONTColors.accent)),
              ],
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            Text('Step 3 of 3', style: URBONTTypography.caption),
            const SizedBox(height: URBONTSpacing.sm),
            Text('Documents & Verification', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.xl),
            
            // License Number
            AppInput(
              label: 'Driver License Number',
              hint: 'DL123456789',
              controller: _licenseNumberController,
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Expiry Date
            Text('License Expiry Date', style: URBONTTypography.label),
            const SizedBox(height: URBONTSpacing.sm),
            GestureDetector(
              onTap: _selectExpiryDate,
              child: Container(
                padding: const EdgeInsets.all(URBONTSpacing.md),
                decoration: BoxDecoration(
                  border: Border.all(color: URBONTColors.border),
                  borderRadius: BorderRadius.circular(URBONTRadius.md),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _expiryDate != null
                          ? '${_expiryDate!.month}/${_expiryDate!.day}/${_expiryDate!.year}'
                          : 'Select date',
                      style: URBONTTypography.body,
                    ),
                    const Icon(Icons.calendar_today, color: URBONTColors.accent),
                  ],
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // License Photos
            Text('Driver License Photos', style: URBONTTypography.h3),
            const SizedBox(height: URBONTSpacing.md),
            
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _uploadLicenseFront,
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: URBONTColors.surface,
                        borderRadius: BorderRadius.circular(URBONTRadius.md),
                        border: Border.all(color: URBONTColors.accent),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _licenseFrontPath == null ? Icons.add_a_photo : Icons.check_circle,
                            color: _licenseFrontPath == null ? URBONTColors.accent : URBONTColors.success,
                            size: 32,
                          ),
                          const SizedBox(height: URBONTSpacing.sm),
                          Text('Front', style: URBONTTypography.caption),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: URBONTSpacing.sm),
                Expanded(
                  child: GestureDetector(
                    onTap: _uploadLicenseBack,
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: URBONTColors.surface,
                        borderRadius: BorderRadius.circular(URBONTRadius.md),
                        border: Border.all(color: URBONTColors.accent),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _licenseBackPath == null ? Icons.add_a_photo : Icons.check_circle,
                            color: _licenseBackPath == null ? URBONTColors.accent : URBONTColors.success,
                            size: 32,
                          ),
                          const SizedBox(height: URBONTSpacing.sm),
                          Text('Back', style: URBONTTypography.caption),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Selfie Verification
            Text('Liveness Check', style: URBONTTypography.h3),
            const SizedBox(height: URBONTSpacing.sm),
            Text(
              'Take a selfie holding your driver license',
              style: URBONTTypography.caption,
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            SecondaryButton(
              label: _selfiePath == null ? 'Take Selfie' : 'Selfie Captured ✓',
              icon: Icons.camera_alt,
              onPressed: _uploadSelfie,
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Terms & Conditions
            CheckboxListTile(
              title: Text(
                'I agree to the Terms & Conditions and Privacy Policy',
                style: URBONTTypography.body,
              ),
              value: _agreedToTerms,
              onChanged: (value) => setState(() => _agreedToTerms = value!),
              activeColor: URBONTColors.accent,
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [URBONTShadows.lg],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryButton(
                label: _isSubmitting ? 'Submitting...' : 'Submit for Review',
                onPressed: _isSubmitting ? null : _submit,
              ),
              const SizedBox(height: URBONTSpacing.sm),
              TextButton(
                onPressed: widget.onBack,
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _licenseNumberController.dispose();
    super.dispose();
  }
}
