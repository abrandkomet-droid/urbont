import 'package:flutter/material.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/app_input.dart';

class PassengerForgotPasswordScreen extends StatefulWidget {
  const PassengerForgotPasswordScreen({super.key});
  
  @override
  State<PassengerForgotPasswordScreen> createState() => _PassengerForgotPasswordScreenState();
}

class _PassengerForgotPasswordScreenState extends State<PassengerForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _emailSent = false;
  
  Future<void> _sendResetEmail() async {
    setState(() => _isLoading = true);
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    setState(() {
      _isLoading = false;
      _emailSent = true;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Forgot Password',
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        child: _emailSent
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 80,
                    color: URBONTColors.success,
                  ),
                  const SizedBox(height: URBONTSpacing.lg),
                  Text(
                    'Check your email',
                    style: URBONTTypography.h2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: URBONTSpacing.sm),
                  Text(
                    'We\'ve sent password reset instructions to ${_emailController.text}',
                    style: URBONTTypography.body.copyWith(
                      color: URBONTColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reset your password',
                    style: URBONTTypography.h2,
                  ),
                  const SizedBox(height: URBONTSpacing.sm),
                  Text(
                    'Enter your email address and we\'ll send you instructions to reset your password',
                    style: URBONTTypography.body.copyWith(
                      color: URBONTColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: URBONTSpacing.xl),
                  AppInput(
                    label: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: URBONTSpacing.lg),
                  PrimaryButton(
                    label: 'Send Reset Link',
                    onPressed: _sendResetEmail,
                    isLoading: _isLoading,
                  ),
                ],
              ),
      ),
    );
  }
}
