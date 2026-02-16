import 'package:flutter/material.dart';
import '../../shared/widgets/URBONT_app_bar.dart';
import '../../shared/widgets/passenger_bottom_nav_bar.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/secondary_button.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';

class PassengerHomeScreen extends StatefulWidget {
  const PassengerHomeScreen({super.key});
  
  @override
  State<PassengerHomeScreen> createState() => _PassengerHomeScreenState();
}

class _PassengerHomeScreenState extends State<PassengerHomeScreen> {
  int _currentIndex = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Mr&Ms Limo',
        showBackButton: false,
        showLogo: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Text(
              'Good morning, John',
              style: URBONTTypography.h2,
            ),
            const SizedBox(height: URBONTSpacing.sm),
            Text(
              'Where would you like to go today?',
              style: URBONTTypography.body.copyWith(
                color: URBONTColors.textSecondary,
              ),
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            // Booking Card
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: URBONTColors.accent,
                        size: 24,
                      ),
                      const SizedBox(width: URBONTSpacing.sm),
                      Text('Book a Ride', style: URBONTTypography.h3),
                    ],
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  
                  // Pickup
                  Container(
                    padding: const EdgeInsets.all(URBONTSpacing.md),
                    decoration: BoxDecoration(
                      color: URBONTColors.surface,
                      borderRadius: BorderRadius.circular(URBONTRadius.md),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.my_location, size: 20, color: URBONTColors.accent),
                        const SizedBox(width: URBONTSpacing.sm),
                        Text('Pickup location', style: URBONTTypography.body),
                      ],
                    ),
                  ),
                  const SizedBox(height: URBONTSpacing.sm),
                  
                  // Dropoff
                  Container(
                    padding: const EdgeInsets.all(URBONTSpacing.md),
                    decoration: BoxDecoration(
                      color: URBONTColors.surface,
                      borderRadius: BorderRadius.circular(URBONTRadius.md),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, size: 20, color: URBONTColors.textSecondary),
                        const SizedBox(width: URBONTSpacing.sm),
                        Text('Drop-off location', style: URBONTTypography.body),
                      ],
                    ),
                  ),
                  const SizedBox(height: URBONTSpacing.md),
                  
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          label: 'Book Now',
                          onPressed: () => context.push('/passenger/booking'),
                        ),
                      ),
                      const SizedBox(width: URBONTSpacing.sm),
                      Expanded(
                        child: SecondaryButton(
                          label: 'Schedule',
                          icon: Icons.calendar_today,
                          onPressed: () => context.push('/passenger/booking'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            // Upcoming Trips
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Upcoming Trips', style: URBONTTypography.h3),
                TextButton(
                  onPressed: () {},
                  child: Text('View All', style: URBONTTypography.label.copyWith(
                    color: URBONTColors.accent,
                  )),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.sm),
            
            AppCard(
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: URBONTColors.accent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(URBONTRadius.md),
                    ),
                    child: const Icon(Icons.directions_car, color: URBONTColors.accent, size: 32),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Airport Transfer', style: URBONTTypography.label),
                        const SizedBox(height: 4),
                        Text(
                          'Tomorrow, 10:00 AM',
                          style: URBONTTypography.caption,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'JFK Airport → Manhattan',
                          style: URBONTTypography.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: URBONTColors.textSecondary),
                ],
              ),
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            // Loyalty Tokens
            AppCard(
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: URBONTColors.warning.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(URBONTRadius.full),
                    ),
                    child: const Icon(Icons.stars, color: URBONTColors.warning, size: 24),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Loyalty Tokens', style: URBONTTypography.label),
                        const SizedBox(height: 4),
                        Text(
                          'You have 14 tokens',
                          style: URBONTTypography.caption,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text('Redeem', style: URBONTTypography.label.copyWith(
                      color: URBONTColors.accent,
                    )),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: PassengerBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
