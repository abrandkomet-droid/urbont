import 'package:flutter/material.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';

class DriverPendingReviewScreen extends StatelessWidget {
  const DriverPendingReviewScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: URBONTColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(URBONTSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.hourglass_empty,
                  size: 64,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: URBONTSpacing.xl),
              const Text(
                'Application Submitted',
                style: TextStyle(
                  fontFamily: 'MuseoModerno',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: URBONTSpacing.md),
              const Text(
                'Thank you for applying to join Mr&Ms Limo!',
                style: TextStyle(
                  fontFamily: 'Helvetica',
                  fontSize: 16,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: URBONTSpacing.lg),
              Container(
                padding: const EdgeInsets.all(URBONTSpacing.md),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(URBONTRadius.lg),
                ),
                child: const Column(
                  children: [
                    Text(
                      'What\'s Next?',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: URBONTSpacing.md),
                    Text(
                      '1. Our team will review your application\n2. We\'ll verify your documents\n3. You\'ll receive an email within 2-3 business days\n4. Once approved, you can start accepting rides!',
                      style: TextStyle(
                        fontFamily: 'Helvetica',
                        fontSize: 14,
                        color: Colors.white70,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
