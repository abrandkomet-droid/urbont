import 'package:flutter/material.dart';
import '../../core/theme/urbont_colors.dart';
import '../../core/theme/urbont_typography.dart';
import '../../core/theme/urbont_spacing.dart';
import '../../shared/widgets/urbont_app_bar.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_input.dart';

class PassengersScreen extends StatefulWidget {
  const PassengersScreen({super.key});
  
  @override
  State<PassengersScreen> createState() => _PassengersScreenState();
}

class _PassengersScreenState extends State<PassengersScreen> {
  final _searchController = TextEditingController();
  
  // Mock data (TODO: Fetch from Supabase)
  final List<Map<String, dynamic>> _passengers = [
    {
      'id': '1',
      'name': 'Sarah Johnson',
      'email': 'sarah.j@example.com',
      'phone': '+1 (555) 111-2222',
      'totalTrips': 45,
      'tokensBalance': 12,
      'status': 'active',
      'totalSpent': 890.50,
    },
    {
      'id': '2',
      'name': 'Michael Brown',
      'email': 'michael.b@example.com',
      'phone': '+1 (555) 222-3333',
      'totalTrips': 28,
      'tokensBalance': 5,
      'status': 'active',
      'totalSpent': 560.00,
    },
    {
      'id': '3',
      'name': 'Emily Davis',
      'email': 'emily.d@example.com',
      'phone': '+1 (555) 333-4444',
      'totalTrips': 67,
      'tokensBalance': 20,
      'status': 'active',
      'totalSpent': 1340.00,
    },
    {
      'id': '4',
      'name': 'David Wilson',
      'email': 'david.w@example.com',
      'phone': '+1 (555) 444-5555',
      'totalTrips': 12,
      'tokensBalance': 0,
      'status': 'banned',
      'totalSpent': 240.00,
    },
  ];
  
  List<Map<String, dynamic>> get _filteredPassengers {
    if (_searchController.text.isEmpty) return _passengers;
    
    final query = _searchController.text.toLowerCase();
    return _passengers.where((p) {
      return p['name'].toLowerCase().contains(query) ||
             p['email'].toLowerCase().contains(query) ||
             p['phone'].contains(query);
    }).toList();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Passenger Management',
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(URBONTSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            SizedBox(
              width: 400,
              child: AppInput(
                controller: _searchController,
                hint: 'Search by name, email, or phone...',
                prefixIcon: Icons.search,
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            // Stats Row
            Row(
              children: [
                _buildStatCard('Total Passengers', _passengers.length.toString()),
                const SizedBox(width: URBONTSpacing.md),
                _buildStatCard('Active', _passengers.where((p) => p['status'] == 'active').length.toString()),
                const SizedBox(width: URBONTSpacing.md),
                _buildStatCard('Banned', _passengers.where((p) => p['status'] == 'banned').length.toString()),
              ],
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            // Data Table
            Expanded(
              child: AppCard(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                    child: DataTable(
                      headingRowColor: WidgetStateProperty.all(URBONTColors.surface),
                      columns: const [
                        DataColumn(label: Text('Photo')),
                        DataColumn(label: Text('Name')),
                        DataColumn(label: Text('Email')),
                        DataColumn(label: Text('Phone')),
                        DataColumn(label: Text('Total Trips')),
                        DataColumn(label: Text('Tokens')),
                        DataColumn(label: Text('Total Spent')),
                        DataColumn(label: Text('Status')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: _filteredPassengers.map((passenger) {
                        return DataRow(
                          cells: [
                            DataCell(
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: URBONTColors.accent.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person,
                                  color: URBONTColors.accent,
                                  size: 20,
                                ),
                              ),
                            ),
                            DataCell(Text(passenger['name'])),
                            DataCell(Text(passenger['email'])),
                            DataCell(Text(passenger['phone'])),
                            DataCell(Text(passenger['totalTrips'].toString())),
                            DataCell(
                              Row(
                                children: [
                                  const Icon(Icons.stars, color: URBONTColors.warning, size: 16),
                                  const SizedBox(width: 4),
                                  Text(passenger['tokensBalance'].toString()),
                                ],
                              ),
                            ),
                            DataCell(Text('\$${passenger['totalSpent'].toStringAsFixed(2)}')),
                            DataCell(_buildStatusChip(passenger['status'])),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.visibility, size: 20),
                                    onPressed: () => _viewPassengerProfile(passenger),
                                    tooltip: 'View Profile',
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.history, size: 20),
                                    onPressed: () => _viewHistory(passenger),
                                    tooltip: 'View History',
                                  ),
                                  if (passenger['status'] == 'active')
                                    IconButton(
                                      icon: const Icon(Icons.block, size: 20),
                                      color: URBONTColors.error,
                                      onPressed: () => _banPassenger(passenger),
                                      tooltip: 'Ban',
                                    ),
                                  if (passenger['status'] == 'banned')
                                    IconButton(
                                      icon: const Icon(Icons.restore, size: 20),
                                      color: URBONTColors.success,
                                      onPressed: () => _unbanPassenger(passenger),
                                      tooltip: 'Unban',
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
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatCard(String label, String value) {
    return Expanded(
      child: AppCard(
        child: Padding(
          padding: const EdgeInsets.all(URBONTSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: URBONTTypography.h2.copyWith(color: URBONTColors.accent),
              ),
              Text(label, style: URBONTTypography.caption),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildStatusChip(String status) {
    final color = status == 'active' ? URBONTColors.success : URBONTColors.error;
    final label = status == 'active' ? 'Active' : 'Banned';
    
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
  
  void _viewPassengerProfile(Map<String, dynamic> passenger) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(passenger['name']),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Email', passenger['email']),
              _buildInfoRow('Phone', passenger['phone']),
              _buildInfoRow('Total Trips', passenger['totalTrips'].toString()),
              _buildInfoRow('Tokens Balance', '${passenger['tokensBalance']} 🪙'),
              _buildInfoRow('Total Spent', '\$${passenger['totalSpent'].toStringAsFixed(2)}'),
              _buildInfoRow('Status', passenger['status'].toUpperCase()),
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
  
  void _viewHistory(Map<String, dynamic> passenger) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Viewing history for ${passenger['name']}')),
    );
    // TODO: Navigate to trip history screen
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
  
  void _banPassenger(Map<String, dynamic> passenger) {
    // TODO: Update Supabase
    setState(() {
      passenger['status'] = 'banned';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${passenger['name']} banned')),
    );
  }
  
  void _unbanPassenger(Map<String, dynamic> passenger) {
    // TODO: Update Supabase
    setState(() {
      passenger['status'] = 'active';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${passenger['name']} unbanned')),
    );
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
