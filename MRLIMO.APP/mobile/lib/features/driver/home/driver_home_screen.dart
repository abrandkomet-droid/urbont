import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/app_card.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});
  
  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  bool _isOnline = false;
  
  // Mock data (TODO: Fetch from Supabase)
  final double _todayEarnings = 245.50;
  final int _todayTrips = 8;
  final double _rating = 4.9;
  final int _driverLevel = 2;
  final String _levelName = 'Gold';
  final bool _hasActiveRide = false;
  final bool _hasPendingRequest = true;
  
  void _toggleOnline() {
    setState(() => _isOnline = !_isOnline);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isOnline ? 'You are now online' : 'You are now offline'),
        backgroundColor: _isOnline ? URBONTColors.success : URBONTColors.error,
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: URBONTColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            // TODO: Refresh data
            await Future.delayed(const Duration(seconds: 1));
          },
          child: ListView(
            padding: const EdgeInsets.all(URBONTSpacing.md),
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome back,', style: URBONTTypography.caption),
                      Text('John Smith', style: URBONTTypography.h2),
                    ],
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: URBONTColors.accent.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person, color: URBONTColors.accent),
                  ),
                ],
              ),
              const SizedBox(height: URBONTSpacing.xl),
              
              // Online/Offline Toggle
              AppCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isOnline ? 'You\'re Online' : 'You\'re Offline',
                          style: URBONTTypography.h3,
                        ),
                        Text(
                          _isOnline ? 'Ready to accept rides' : 'Go online to start earning',
                          style: URBONTTypography.caption,
                        ),
                      ],
                    ),
                    Switch(
                      value: _isOnline,
                      onChanged: (value) => _toggleOnline(),
                      activeColor: URBONTColors.success,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: URBONTSpacing.lg),
              
              // Today's Stats
              Text('Today\'s Performance', style: URBONTTypography.h3),
              const SizedBox(height: URBONTSpacing.md),
              
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.attach_money,
                      label: 'Earnings',
                      value: '\$${_todayEarnings.toStringAsFixed(2)}',
                      color: URBONTColors.success,
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.directions_car,
                      label: 'Trips',
                      value: '$_todayTrips',
                      color: URBONTColors.accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: URBONTSpacing.sm),
              
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.star,
                      label: 'Rating',
                      value: '$_rating',
                      color: URBONTColors.warning,
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.military_tech,
                      label: 'Level',
                      value: _levelName,
                      color: URBONTColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: URBONTSpacing.lg),
              
              // Pending Ride Request
              if (_hasPendingRequest && _isOnline) ...[
                Text('New Ride Request', style: URBONTTypography.h3),
                const SizedBox(height: URBONTSpacing.md),
                
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Passenger Request', style: URBONTTypography.h3),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: URBONTSpacing.sm,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: URBONTColors.warning.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(URBONTRadius.full),
                            ),
                            child: Text(
                              '30s',
                              style: URBONTTypography.caption.copyWith(
                                color: URBONTColors.warning,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: URBONTSpacing.md),
                      
                      _buildRideDetailRow(Icons.my_location, 'Pickup', '123 Main St, New York'),
                      const SizedBox(height: URBONTSpacing.sm),
                      _buildRideDetailRow(Icons.location_on, 'Dropoff', '456 Park Ave, New York'),
                      const SizedBox(height: URBONTSpacing.sm),
                      _buildRideDetailRow(Icons.route, 'Distance', '3.2 km • 12 min'),
                      const SizedBox(height: URBONTSpacing.sm),
                      _buildRideDetailRow(Icons.attach_money, 'Fare', '\$18.50'),
                      const SizedBox(height: URBONTSpacing.lg),
                      
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () {
                                context.push('/driver/ride/en-route');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: URBONTColors.success,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: const Text('Accept'),
                            ),
                          ),
                          const SizedBox(width: URBONTSpacing.sm),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  // TODO: Decline ride
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: URBONTColors.error,
                                side: const BorderSide(color: URBONTColors.error),
                                padding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: const Text('Decline'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: URBONTSpacing.lg),
              ],
              
              // Quick Actions
              Text('Quick Actions', style: URBONTTypography.h3),
              const SizedBox(height: URBONTSpacing.md),
              
              Row(
                children: [
                  Expanded(
                    child: _buildActionCard(
                      icon: Icons.history,
                      label: 'My Rides',
                      onTap: () {
                        // Navigate to rides tab
                      },
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: _buildActionCard(
                      icon: Icons.account_balance_wallet,
                      label: 'Earnings',
                      onTap: () {
                        // Navigate to earnings tab
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: URBONTSpacing.sm),
              
              Row(
                children: [
                  Expanded(
                    child: _buildActionCard(
                      icon: Icons.school,
                      label: 'Academy',
                      onTap: () {
                        // Navigate to academy tab
                      },
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: _buildActionCard(
                      icon: Icons.support_agent,
                      label: 'Support',
                      onTap: () {
                        // TODO: Navigate to support
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return AppCard(
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: URBONTSpacing.sm),
          Text(value, style: URBONTTypography.h2.copyWith(color: color)),
          Text(label, style: URBONTTypography.caption),
        ],
      ),
    );
  }
  
  Widget _buildRideDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: URBONTColors.accent),
        const SizedBox(width: URBONTSpacing.sm),
        Text('$label: ', style: URBONTTypography.caption),
        Expanded(
          child: Text(value, style: URBONTTypography.body),
        ),
      ],
    );
  }
  
  Widget _buildActionCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return AppCard(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: URBONTColors.accent, size: 32),
          const SizedBox(height: URBONTSpacing.sm),
          Text(label, style: URBONTTypography.label, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
