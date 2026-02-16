import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/urbont_colors.dart';
import '../../core/theme/urbont_typography.dart';
import '../../core/theme/urbont_spacing.dart';
import '../../shared/widgets/urbont_app_bar.dart';
import '../../shared/widgets/app_card.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});
  
  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  String _selectedPeriod = 'Last 7 days';
  
  // Mock data (TODO: Fetch from Supabase)
  final double _totalRevenue = 12450.50;
  final int _completedRides = 342;
  final int _activeDrivers = 28;
  final int _activePassengers = 156;
  
  final List<FlSpot> _revenueData = [
    const FlSpot(0, 1200),
    const FlSpot(1, 1800),
    const FlSpot(2, 1500),
    const FlSpot(3, 2200),
    const FlSpot(4, 1900),
    const FlSpot(5, 2400),
    const FlSpot(6, 2100),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'URBONT Admin Dashboard',
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(URBONTSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Period Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Overview', style: URBONTTypography.h1),
                DropdownButton<String>(
                  value: _selectedPeriod,
                  items: ['Last 7 days', 'Last 30 days', 'All time']
                      .map((period) => DropdownMenuItem(
                            value: period,
                            child: Text(period),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedPeriod = value!);
                  },
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Stats Grid
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 1200;
                return Wrap(
                  spacing: URBONTSpacing.lg,
                  runSpacing: URBONTSpacing.lg,
                  children: [
                    SizedBox(
                      width: isWide ? (constraints.maxWidth - URBONTSpacing.lg * 3) / 4 : (constraints.maxWidth - URBONTSpacing.lg) / 2,
                      child: _buildStatCard(
                        title: 'Total Revenue',
                        value: '\$${_totalRevenue.toStringAsFixed(2)}',
                        icon: Icons.attach_money,
                        color: URBONTColors.success,
                      ),
                    ),
                    SizedBox(
                      width: isWide ? (constraints.maxWidth - URBONTSpacing.lg * 3) / 4 : (constraints.maxWidth - URBONTSpacing.lg) / 2,
                      child: _buildStatCard(
                        title: 'Completed Rides',
                        value: _completedRides.toString(),
                        icon: Icons.check_circle,
                        color: URBONTColors.accent,
                      ),
                    ),
                    SizedBox(
                      width: isWide ? (constraints.maxWidth - URBONTSpacing.lg * 3) / 4 : (constraints.maxWidth - URBONTSpacing.lg) / 2,
                      child: _buildStatCard(
                        title: 'Active Drivers',
                        value: _activeDrivers.toString(),
                        icon: Icons.directions_car,
                        color: URBONTColors.warning,
                      ),
                    ),
                    SizedBox(
                      width: isWide ? (constraints.maxWidth - URBONTSpacing.lg * 3) / 4 : (constraints.maxWidth - URBONTSpacing.lg) / 2,
                      child: _buildStatCard(
                        title: 'Active Passengers',
                        value: _activePassengers.toString(),
                        icon: Icons.people,
                        color: const Color(0xFF9333EA), // Purple
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Revenue Chart
            Text('Revenue Trend', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.md),
            AppCard(
              child: SizedBox(
                height: 300,
                child: Padding(
                  padding: const EdgeInsets.all(URBONTSpacing.md),
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: 500,
                        getDrawingHorizontalLine: (value) {
                          return FlLine(
                            color: URBONTColors.border,
                            strokeWidth: 1,
                          );
                        },
                      ),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 50,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '\$${value.toInt()}',
                                style: URBONTTypography.caption,
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                              if (value.toInt() >= 0 && value.toInt() < days.length) {
                                return Text(
                                  days[value.toInt()],
                                  style: URBONTTypography.caption,
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: _revenueData,
                          isCurved: true,
                          color: URBONTColors.accent,
                          barWidth: 3,
                          dotData: const FlDotData(show: true),
                          belowBarData: BarAreaData(
                            show: true,
                            color: URBONTColors.accent.withOpacity(0.1),
                          ),
                        ),
                      ],
                      minY: 0,
                      maxY: 3000,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Quick Actions
            Text('Quick Actions', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.md),
            Wrap(
              spacing: URBONTSpacing.md,
              runSpacing: URBONTSpacing.md,
              children: [
                _buildActionButton(
                  'Add Driver',
                  Icons.person_add,
                  () {
                    // TODO: Navigate to add driver
                  },
                ),
                _buildActionButton(
                  'View Reports',
                  Icons.assessment,
                  () {
                    // TODO: Navigate to reports
                  },
                ),
                _buildActionButton(
                  'Settings',
                  Icons.settings,
                  () {
                    // TODO: Navigate to settings
                  },
                ),
                _buildActionButton(
                  'Manage Drivers',
                  Icons.directions_car,
                  () {
                    // TODO: Navigate to drivers
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(URBONTSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 32),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.trending_up, color: color, size: 16),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            Text(
              value,
              style: URBONTTypography.h1.copyWith(
                color: color,
                fontSize: 32,
              ),
            ),
            const SizedBox(height: URBONTSpacing.xs),
            Text(
              title,
              style: URBONTTypography.body.copyWith(
                color: URBONTColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: URBONTColors.accent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: URBONTSpacing.lg,
          vertical: URBONTSpacing.md,
        ),
      ),
    );
  }
}
