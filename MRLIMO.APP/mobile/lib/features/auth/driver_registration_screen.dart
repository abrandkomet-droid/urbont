import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/app_input.dart';
import '../../core/services/URBONT_auth_service.dart';

class DriverRegistrationScreen extends StatefulWidget {
  const DriverRegistrationScreen({super.key});
  
  @override
  State<DriverRegistrationScreen> createState() => _DriverRegistrationScreenState();
}

class _DriverRegistrationScreenState extends State<DriverRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _authService = URBONTAuthService();
  int _currentStep = 0;
  bool _isLoading = false;
  
  // Controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _licenseController = TextEditingController();
  final _vehicleMakeController = TextEditingController();
  final _vehicleModelController = TextEditingController();
  final _vehicleYearController = TextEditingController();
  final _vehicleColorController = TextEditingController();
  final _vehiclePlateController = TextEditingController();
  
  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      await _authService.signUpDriver(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        phone: _phoneController.text.trim(),
        licenseNumber: _licenseController.text.trim(),
        vehicleMake: _vehicleMakeController.text.trim(),
        vehicleModel: _vehicleModelController.text.trim(),
        vehicleYear: int.parse(_vehicleYearController.text),
        vehicleColor: _vehicleColorController.text.trim(),
        vehiclePlate: _vehiclePlateController.text.trim(),
      );
      
      if (mounted) {
        context.go('/driver/pending-review');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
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
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 4) {
              setState(() => _currentStep++);
            } else {
              _register();
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) {
              setState(() => _currentStep--);
            }
          },
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: URBONTSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: _currentStep == 4 ? 'Submit' : 'Continue',
                      onPressed: details.onStepContinue,
                      isLoading: _isLoading,
                    ),
                  ),
                  if (_currentStep > 0) ...[
                    const SizedBox(width: URBONTSpacing.sm),
                    Expanded(
                      child: TextButton(
                        onPressed: details.onStepCancel,
                        child: const Text('Back'),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
          steps: [
            // Step 1: Personal Info
            Step(
              title: const Text('Personal'),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  AppInput(
                    label: 'First Name',
                    controller: _firstNameController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Last Name',
                    controller: _lastNameController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Phone',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                ],
              ),
            ),
            
            // Step 2: Account
            Step(
              title: const Text('Account'),
              isActive: _currentStep >= 1,
              state: _currentStep > 1 ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  AppInput(
                    label: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v?.isEmpty ?? true) return 'Required';
                      if (!v!.contains('@')) return 'Invalid email';
                      return null;
                    },
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Password',
                    controller: _passwordController,
                    obscureText: true,
                    validator: (v) {
                      if (v?.isEmpty ?? true) return 'Required';
                      if (v!.length < 6) return 'Min 6 characters';
                      return null;
                    },
                  ),
                ],
              ),
            ),
            
            // Step 3: License
            Step(
              title: const Text('License'),
              isActive: _currentStep >= 2,
              state: _currentStep > 2 ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  AppInput(
                    label: 'License Number',
                    controller: _licenseController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                ],
              ),
            ),
            
            // Step 4: Vehicle
            Step(
              title: const Text('Vehicle'),
              isActive: _currentStep >= 3,
              state: _currentStep > 3 ? StepState.complete : StepState.indexed,
              content: Column(
                children: [
                  AppInput(
                    label: 'Make',
                    controller: _vehicleMakeController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Model',
                    controller: _vehicleModelController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Year',
                    controller: _vehicleYearController,
                    keyboardType: TextInputType.number,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Color',
                    controller: _vehicleColorController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'License Plate',
                    controller: _vehiclePlateController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                ],
              ),
            ),
            
            // Step 5: Review
            Step(
              title: const Text('Review'),
              isActive: _currentStep >= 4,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Please review your information', style: URBONTTypography.label),
                  const SizedBox(height: URBONTSpacing.md),
                  Text('Name: ${_firstNameController.text} ${_lastNameController.text}'),
                  Text('Email: ${_emailController.text}'),
                  Text('Phone: ${_phoneController.text}'),
                  Text('License: ${_licenseController.text}'),
                  Text('Vehicle: ${_vehicleYearController.text} ${_vehicleMakeController.text} ${_vehicleModelController.text}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
