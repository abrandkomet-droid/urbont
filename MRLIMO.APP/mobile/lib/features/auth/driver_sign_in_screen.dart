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

class DriverSignInScreen extends StatefulWidget {
  const DriverSignInScreen({super.key});
  
  @override
  State<DriverSignInScreen> createState() => _DriverSignInScreenState();
}

class _DriverSignInScreenState extends State<DriverSignInScreen> {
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
        if (result['role'] == 'driver') {
          context.go('/driver/home');
        } else {
          setState(() {
            _errorMessage = 'This account is not a driver account';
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
        title: 'Driver Sign In',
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
                'Welcome back, Driver',
                style: URBONTTypography.h1,
              ),
              const SizedBox(height: URBONTSpacing.sm),
              Text(
                'Sign in to start accepting rides',
                style: URBONTTypography.body.copyWith(
                  color: URBONTColors.textSecondary,
                ),
              ),
              const SizedBox(height: URBONTSpacing.xl),
              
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
              const SizedBox(height: URBONTSpacing.lg),
              
              PrimaryButton(
                label: 'Sign In',
                onPressed: _signIn,
                isLoading: _isLoading,
              ),
              const SizedBox(height: URBONTSpacing.md),
              
              SecondaryButton(
                label: 'Join as Driver',
                onPressed: () => context.push('/driver/registration'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
