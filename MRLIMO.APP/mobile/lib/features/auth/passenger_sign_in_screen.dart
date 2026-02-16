import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/secondary_button.dart';
import '../../shared/widgets/app_input.dart';
import '../../core/services/URBONT_auth_service.dart';

class PassengerSignInScreen extends StatefulWidget {
  const PassengerSignInScreen({super.key});
  
  @override
  State<PassengerSignInScreen> createState() => _PassengerSignInScreenState();
}

class _PassengerSignInScreenState extends State<PassengerSignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authService = URBONTAuthService();
  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _errorMessage;
  
  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    
    try {
      final result = await _authService.signIn(
        _emailController.text.trim(),
        _passwordController.text,
      );
      
      if (mounted) {
        // Navigate based on role
        if (result['role'] == 'passenger') {
          context.go('/passenger/home');
        } else {
          setState(() {
            _errorMessage = 'This account is not a passenger account';
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Invalid email or password';
        _isLoading = false;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Passenger Sign In',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back',
                style: URBONTTypography.h1,
              ),
              const SizedBox(height: URBONTSpacing.sm),
              Text(
                'Sign in to continue booking premium rides',
                style: URBONTTypography.body.copyWith(
                  color: URBONTColors.textSecondary,
                ),
              ),
              const SizedBox(height: URBONTSpacing.xl),
              
              // Error message
              if (_errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(URBONTSpacing.md),
                  margin: const EdgeInsets.only(bottom: URBONTSpacing.md),
                  decoration: BoxDecoration(
                    color: URBONTColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(URBONTRadius.md),
                    border: Border.all(color: URBONTColors.error),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: URBONTColors.error),
                      const SizedBox(width: URBONTSpacing.sm),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: URBONTTypography.body.copyWith(
                            color: URBONTColors.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              
              // Email
              AppInput(
                label: 'Email',
                hint: 'your.email@example.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: URBONTSpacing.md),
              
              // Password
              AppInput(
                label: 'Password',
                hint: '••••••••',
                controller: _passwordController,
                obscureText: _obscurePassword,
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  ),
                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: URBONTSpacing.sm),
              
              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.push('/passenger/forgot-password'),
                  child: Text(
                    'Forgot password?',
                    style: URBONTTypography.label.copyWith(
                      color: URBONTColors.accent,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: URBONTSpacing.lg),
              
              // Sign in button
              PrimaryButton(
                label: 'Sign In',
                onPressed: _signIn,
                isLoading: _isLoading,
              ),
              const SizedBox(height: URBONTSpacing.md),
              
              // Create account button
              SecondaryButton(
                label: 'Create Account',
                onPressed: () => context.push('/passenger/create-account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
