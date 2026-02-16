import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/app_input.dart';
import '../../core/services/URBONT_auth_service.dart';

class PassengerCreateAccountScreen extends StatefulWidget {
  const PassengerCreateAccountScreen({super.key});
  
  @override
  State<PassengerCreateAccountScreen> createState() => _PassengerCreateAccountScreenState();
}

class _PassengerCreateAccountScreenState extends State<PassengerCreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _authService = URBONTAuthService();
  int _currentStep = 0;
  bool _isLoading = false;
  
  // Form controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String _passengerType = 'personal';
  
  Future<void> _createAccount() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      await _authService.signUpPassenger(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        phone: _phoneController.text.trim(),
        country: _countryController.text.trim(),
        passengerType: _passengerType,
      );
      
      if (mounted) {
        context.go('/passenger/home');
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
        title: 'Create Account',
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: Stepper(
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 2) {
              setState(() => _currentStep++);
            } else {
              _createAccount();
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
                      label: _currentStep == 2 ? 'Create Account' : 'Continue',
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
              title: const Text('Personal Info'),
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
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Country',
                    controller: _countryController,
                    validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
                  ),
                ],
              ),
            ),
            
            // Step 2: Account Info
            Step(
              title: const Text('Account Info'),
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
                  const SizedBox(height: URBONTSpacing.md),
                  AppInput(
                    label: 'Confirm Password',
                    controller: _confirmPasswordController,
                    obscureText: true,
                    validator: (v) {
                      if (v != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            
            // Step 3: Passenger Type
            Step(
              title: const Text('Passenger Type'),
              isActive: _currentStep >= 2,
              content: Column(
                children: [
                  RadioListTile(
                    title: const Text('Personal'),
                    subtitle: const Text('For personal travel'),
                    value: 'personal',
                    groupValue: _passengerType,
                    onChanged: (v) => setState(() => _passengerType = v!),
                  ),
                  RadioListTile(
                    title: const Text('Business'),
                    subtitle: const Text('For business travel'),
                    value: 'business',
                    groupValue: _passengerType,
                    onChanged: (v) => setState(() => _passengerType = v!),
                  ),
                  RadioListTile(
                    title: const Text('Corporate'),
                    subtitle: const Text('Corporate account'),
                    value: 'corporate',
                    groupValue: _passengerType,
                    onChanged: (v) => setState(() => _passengerType = v!),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
