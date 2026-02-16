import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_card.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Mock data (TODO: Fetch from Supabase)
    const double totalBalance = 2450.75;
    const double thisWeek = 485.50;
    const double thisMonth = 1850.25;
    
    final weeklyData = [
      {'day': 'Mon', 'amount': 65.0},
      {'day': 'Tue', 'amount': 82.5},
      {'day': 'Wed', 'amount': 45.0},
      {'day': 'Thu', 'amount': 95.0},
      {'day': 'Fri', 'amount': 110.0},
      {'day': 'Sat', 'amount': 55.0},
      {'day': 'Sun', 'amount': 33.0},
    ];
    
    final payoutHistory = [
      {'date': 'Feb 10, 2026', 'amount': 450.00, 'status': 'Completed'},
      {'date': 'Feb 3, 2026', 'amount': 520.50, 'status': 'Completed'},
      {'date': 'Jan 27, 2026', 'amount': 380.25, 'status': 'Completed'},
    ];
    
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Earnings',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          // Total Balance
          AppCard(
            child: Column(
              children: [
                Text('Total Balance', style: URBONTTypography.caption),
                const SizedBox(height: URBONTSpacing.sm),
                Text(
                  '\$${totalBalance.toStringAsFixed(2)}',
                  style: URBONTTypography.h1.copyWith(
                    color: URBONTColors.success,
                    fontSize: 48,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Period Stats
          Row(
            children: [
              Expanded(
                child: AppCard(
                  child: Column(
                    children: [
                      Text('This Week', style: URBONTTypography.caption),
                      const SizedBox(height: URBONTSpacing.sm),
                      Text(
                        '\$${thisWeek.toStringAsFixed(2)}',
                        style: URBONTTypography.h2.copyWith(
                          color: URBONTColors.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: URBONTSpacing.sm),
              Expanded(
                child: AppCard(
                  child: Column(
                    children: [
                      Text('This Month', style: URBONTTypography.caption),
                      const SizedBox(height: URBONTSpacing.sm),
                      Text(
                        '\$${thisMonth.toStringAsFixed(2)}',
                        style: URBONTTypography.h2.copyWith(
                          color: URBONTColors.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Weekly Chart
          Text('Last 7 Days', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 120,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= 0 && value.toInt() < weeklyData.length) {
                            return Text(
                              weeklyData[value.toInt()]['day'] as String,
                              style: URBONTTypography.caption,
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: weeklyData.asMap().entries.map((entry) {
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value['amount'] as double,
                          color: URBONTColors.accent,
                          width: 16,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Request Payout Button
          PrimaryButton(
            label: 'Request Payout',
            icon: Icons.account_balance,
            onPressed: () {
              // TODO: Request payout
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Payout request (TODO: Implement)')),
              );
            },
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Payout History
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Payout History', style: URBONTTypography.h3),
            ],
          ),
          const SizedBox(height: URBONTSpacing.md),
          
          ...payoutHistory.map((payout) => Padding(
            padding: const EdgeInsets.only(bottom: URBONTSpacing.sm),
            child: AppCard(
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: URBONTColors.success.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: URBONTColors.success,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: URBONTSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(payout['date'] as String, style: URBONTTypography.body),
                        Text(payout['status'] as String, style: URBONTTypography.caption),
                      ],
                    ),
                  ),
                  Text(
                    '\$${(payout['amount'] as double).toStringAsFixed(2)}',
                    style: URBONTTypography.h3.copyWith(
                      color: URBONTColors.success,
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
