import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_input.dart';

class DriverOnboardingStep1 extends StatefulWidget {
  final Function(Map<String, dynamic>) onNext;
  
  const DriverOnboardingStep1({
    required this.onNext,
    super.key,
  });
  
  @override
  State<DriverOnboardingStep1> createState() => _DriverOnboardingStep1State();
}

class _DriverOnboardingStep1State extends State<DriverOnboardingStep1> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  String _selectedLanguage = 'en';
  String? _profilePhotoPath;
  
  void _uploadPhoto() {
    // TODO: Implement image picker
    setState(() {
      _profilePhotoPath = 'mock_photo.jpg';
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Photo upload (TODO: Implement)')),
    );
  }
  
  void _continue() {
    if (_formKey.currentState!.validate()) {
      widget.onNext({
        'firstName': _firstNameController.text,
        'lastName': _lastNameController.text,
        'phone': _phoneController.text,
        'email': _emailController.text,
        'language': _selectedLanguage,
        'profilePhoto': _profilePhotoPath,
      });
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
            // Progress Indicator
            Row(
              children: [
                Expanded(child: Container(height: 4, color: URBONTColors.accent)),
                Expanded(child: Container(height: 4, color: URBONTColors.border)),
                Expanded(child: Container(height: 4, color: URBONTColors.border)),
              ],
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            Text('Step 1 of 3', style: URBONTTypography.caption),
            const SizedBox(height: URBONTSpacing.sm),
            Text('Basic Information', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Profile Photo
            Center(
              child: GestureDetector(
                onTap: _uploadPhoto,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: URBONTColors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: URBONTColors.accent, width: 2),
                  ),
                  child: _profilePhotoPath == null
                      ? const Icon(Icons.camera_alt, size: 40, color: URBONTColors.accent)
                      : const Icon(Icons.person, size: 60, color: URBONTColors.accent),
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.sm),
            Center(
              child: Text(
                'Upload Profile Photo',
                style: URBONTTypography.caption.copyWith(color: URBONTColors.accent),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Name Fields
            Row(
              children: [
                Expanded(
                  child: AppInput(
                    label: 'First Name',
                    hint: 'John',
                    controller: _firstNameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: URBONTSpacing.sm),
                Expanded(
                  child: AppInput(
                    label: 'Last Name',
                    hint: 'Smith',
                    controller: _lastNameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Phone
            AppInput(
              label: 'Phone Number',
              hint: '+1 (555) 123-4567',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              prefixIcon: const Icon(Icons.phone),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Phone number is required';
                }
                return null;
              },
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Email
            AppInput(
              label: 'Email',
              hint: 'john.smith@example.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email is required';
                }
                if (!value.contains('@')) {
                  return 'Invalid email';
                }
                return null;
              },
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Language Selection
            Text('Preferred Language', style: URBONTTypography.label),
            const SizedBox(height: URBONTSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('English'),
                    value: 'en',
                    groupValue: _selectedLanguage,
                    onChanged: (value) => setState(() => _selectedLanguage = value!),
                    activeColor: URBONTColors.accent,
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Español'),
                    value: 'es',
                    groupValue: _selectedLanguage,
                    onChanged: (value) => setState(() => _selectedLanguage = value!),
                    activeColor: URBONTColors.accent,
                  ),
                ),
              ],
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
          child: PrimaryButton(
            label: 'Continue',
            onPressed: _continue,
          ),
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
