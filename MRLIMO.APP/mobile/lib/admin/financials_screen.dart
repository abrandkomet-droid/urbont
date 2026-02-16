import 'package:flutter/material.dart';
import '../../core/theme/urbont_colors.dart';
import '../../core/theme/urbont_typography.dart';
import '../../core/theme/urbont_spacing.dart';
import '../../shared/widgets/urbont_app_bar.dart';
import '../../shared/widgets/app_card.dart';

class FinancialsScreen extends StatefulWidget {
  const FinancialsScreen({super.key});
  
  @override
  State<FinancialsScreen> createState() => _FinancialsScreenState();
}

class _FinancialsScreenState extends State<FinancialsScreen> {
  // Mock data (TODO: Fetch from Supabase)
  final double _poolBalance = 45230.75;
  final double _pendingPayouts = 3450.00;
  final double _feesEarned = 8920.50;
  
  final List<Map<String, dynamic>> _payoutRequests = [
    {
      'id': '1',
      'driverName': 'John Smith',
      'amount': 850.00,
      'requestDate': '2024-02-15',
      'status': 'pending',
    },
    {
      'id': '2',
      'driverName': 'Maria Garcia',
      'amount': 1200.00,
      'requestDate': '2024-02-15',
      'status': 'pending',
    },
    {
      'id': '3',
      'driverName': 'Carlos Rodriguez',
      'amount': 650.00,
      'requestDate': '2024-02-14',
      'status': 'approved',
    },
    {
      'id': '4',
      'driverName': 'Ana Martinez',
      'amount': 750.00,
      'requestDate': '2024-02-14',
      'status': 'rejected',
    },
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Financials & Payouts',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(URBONTSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Cards
            Text('Financial Overview', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.md),
            
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    title: 'Pool Balance',
                    value: '\$${_poolBalance.toStringAsFixed(2)}',
                    icon: Icons.account_balance,
                    color: URBONTColors.accent,
                  ),
                ),
                const SizedBox(width: URBONTSpacing.md),
                Expanded(
                  child: _buildSummaryCard(
                    title: 'Pending Payouts',
                    value: '\$${_pendingPayouts.toStringAsFixed(2)}',
                    icon: Icons.pending_actions,
                    color: URBONTColors.warning,
                  ),
                ),
                const SizedBox(width: URBONTSpacing.md),
                Expanded(
                  child: _buildSummaryCard(
                    title: 'Fees Earned',
                    value: '\$${_feesEarned.toStringAsFixed(2)}',
                    icon: Icons.trending_up,
                    color: URBONTColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Payout Requests Table
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Payout Requests', style: URBONTTypography.h2),
                Row(
                  children: [
                    _buildFilterChip('All', true),
                    const SizedBox(width: URBONTSpacing.sm),
                    _buildFilterChip('Pending', false),
                    const SizedBox(width: URBONTSpacing.sm),
                    _buildFilterChip('Approved', false),
                  ],
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            AppCard(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(URBONTColors.surface),
                  columns: const [
                    DataColumn(label: Text('Driver')),
                    DataColumn(label: Text('Amount')),
                    DataColumn(label: Text('Request Date')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: _payoutRequests.map((request) {
                    return DataRow(
                      cells: [
                        DataCell(Text(request['driverName'])),
                        DataCell(
                          Text(
                            '\$${request['amount'].toStringAsFixed(2)}',
                            style: URBONTTypography.body.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        DataCell(Text(request['requestDate'])),
                        DataCell(_buildStatusChip(request['status'])),
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (request['status'] == 'pending') ...[
                                IconButton(
                                  icon: const Icon(Icons.check_circle, size: 20),
                                  color: URBONTColors.success,
                                  onPressed: () => _approvePayout(request),
                                  tooltip: 'Approve',
                                ),
                                IconButton(
                                  icon: const Icon(Icons.cancel, size: 20),
                                  color: URBONTColors.error,
                                  onPressed: () => _rejectPayout(request),
                                  tooltip: 'Reject',
                                ),
                              ],
                              IconButton(
                                icon: const Icon(Icons.visibility, size: 20),
                                onPressed: () => _viewPayoutDetails(request),
                                tooltip: 'View Details',
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSummaryCard({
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
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_upward, color: color, size: 16),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            Text(
              value,
              style: URBONTTypography.h1.copyWith(
                color: color,
                fontSize: 28,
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
  
  Widget _buildFilterChip(String label, bool isSelected) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        // TODO: Implement filter
      },
      selectedColor: URBONTColors.accent.withOpacity(0.2),
      checkmarkColor: URBONTColors.accent,
    );
  }
  
  Widget _buildStatusChip(String status) {
    Color color;
    String label;
    
    switch (status) {
      case 'pending':
        color = URBONTColors.warning;
        label = 'Pending';
        break;
      case 'approved':
        color = URBONTColors.success;
        label = 'Approved';
        break;
      case 'rejected':
        color = URBONTColors.error;
        label = 'Rejected';
        break;
      default:
        color = URBONTColors.textSecondary;
        label = status;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: URBONTSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(URBONTRadius.sm),
      ),
      child: Text(
        label,
        style: URBONTTypography.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
  
  void _approvePayout(Map<String, dynamic> request) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Approve Payout'),
        content: Text(
          'Approve payout of \$${request['amount'].toStringAsFixed(2)} to ${request['driverName']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Update Supabase
              setState(() {
                request['status'] = 'approved';
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Payout approved')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: URBONTColors.success,
            ),
            child: const Text('Approve'),
          ),
        ],
      ),
    );
  }
  
  void _rejectPayout(Map<String, dynamic> request) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Payout'),
        content: Text(
          'Reject payout of \$${request['amount'].toStringAsFixed(2)} to ${request['driverName']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Update Supabase
              setState(() {
                request['status'] = 'rejected';
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Payout rejected')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: URBONTColors.error,
            ),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }
  
  void _viewPayoutDetails(Map<String, dynamic> request) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payout Details'),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Driver', request['driverName']),
              _buildInfoRow('Amount', '\$${request['amount'].toStringAsFixed(2)}'),
              _buildInfoRow('Request Date', request['requestDate']),
              _buildInfoRow('Status', request['status'].toUpperCase()),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: URBONTSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: URBONTTypography.label),
          Text(value, style: URBONTTypography.body),
        ],
      ),
    );
  }
}
