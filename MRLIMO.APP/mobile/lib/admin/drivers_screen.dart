import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/urbont_colors.dart';
import '../../core/theme/urbont_typography.dart';
import '../../core/theme/urbont_spacing.dart';
import '../../shared/widgets/urbont_app_bar.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_input.dart';

class DriversScreen extends StatefulWidget {
  const DriversScreen({super.key});
  
  @override
  State<DriversScreen> createState() => _DriversScreenState();
}

class _DriversScreenState extends State<DriversScreen> {
  final _searchController = TextEditingController();
  String _selectedTab = 'All';
  
  // Mock data (TODO: Fetch from Supabase)
  final List<Map<String, dynamic>> _drivers = [
    {
      'id': '1',
      'name': 'John Smith',
      'phone': '+1 (555) 123-4567',
      'email': 'john.smith@example.com',
      'rating': 4.8,
      'trips': 120,
      'status': 'approved',
      'earnings': 2450.00,
    },
    {
      'id': '2',
      'name': 'Maria Garcia',
      'phone': '+1 (555) 234-5678',
      'email': 'maria.garcia@example.com',
      'rating': 4.9,
      'trips': 95,
      'status': 'approved',
      'earnings': 1890.00,
    },
    {
      'id': '3',
      'name': 'Carlos Rodriguez',
      'phone': '+1 (555) 345-6789',
      'email': 'carlos.r@example.com',
      'rating': 0.0,
      'trips': 0,
      'status': 'pending',
      'earnings': 0.00,
    },
    {
      'id': '4',
      'name': 'Ana Martinez',
      'phone': '+1 (555) 456-7890',
      'email': 'ana.m@example.com',
      'rating': 4.7,
      'trips': 78,
      'status': 'suspended',
      'earnings': 1560.00,
    },
  ];
  
  List<Map<String, dynamic>> get _filteredDrivers {
    var filtered = _drivers;
    
    // Filter by status tab
    if (_selectedTab != 'All') {
      filtered = filtered.where((d) => d['status'] == _selectedTab.toLowerCase()).toList();
    }
    
    // Filter by search
    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((d) {
        return d['name'].toLowerCase().contains(query) ||
               d['email'].toLowerCase().contains(query) ||
               d['phone'].contains(query);
      }).toList();
    }
    
    return filtered;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: URBONTAppBar(
        title: 'Driver Management',
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              // TODO: Add new driver
            },
            tooltip: 'Add Driver',
          ),
        ],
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
            
            // Status Tabs
            Row(
              children: [
                _buildTab('All'),
                _buildTab('Approved'),
                _buildTab('Pending'),
                _buildTab('Suspended'),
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
                      headingRowColor: WidgetStateProperty.all(
                        URBONTColors.surface,
                      ),
                      columns: const [
                        DataColumn(label: Text('Photo')),
                        DataColumn(label: Text('Name')),
                        DataColumn(label: Text('Phone')),
                        DataColumn(label: Text('Email')),
                        DataColumn(label: Text('Rating')),
                        DataColumn(label: Text('Trips')),
                        DataColumn(label: Text('Status')),
                        DataColumn(label: Text('Actions')),
                      ],
                      rows: _filteredDrivers.map((driver) {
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
                            DataCell(Text(driver['name'])),
                            DataCell(Text(driver['phone'])),
                            DataCell(Text(driver['email'])),
                            DataCell(
                              Row(
                                children: [
                                  const Icon(Icons.star, color: URBONTColors.warning, size: 16),
                                  const SizedBox(width: 4),
                                  Text(driver['rating'].toStringAsFixed(1)),
                                ],
                              ),
                            ),
                            DataCell(Text(driver['trips'].toString())),
                            DataCell(_buildStatusChip(driver['status'])),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.visibility, size: 20),
                                    onPressed: () => _viewDriverProfile(driver),
                                    tooltip: 'View Profile',
                                  ),
                                  if (driver['status'] == 'pending')
                                    IconButton(
                                      icon: const Icon(Icons.check_circle, size: 20),
                                      color: URBONTColors.success,
                                      onPressed: () => _approveDriver(driver),
                                      tooltip: 'Approve',
                                    ),
                                  if (driver['status'] == 'approved')
                                    IconButton(
                                      icon: const Icon(Icons.block, size: 20),
                                      color: URBONTColors.error,
                                      onPressed: () => _suspendDriver(driver),
                                      tooltip: 'Suspend',
                                    ),
                                  if (driver['status'] == 'suspended')
                                    IconButton(
                                      icon: const Icon(Icons.restore, size: 20),
                                      color: URBONTColors.success,
                                      onPressed: () => _reactivateDriver(driver),
                                      tooltip: 'Reactivate',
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
  
  Widget _buildTab(String label) {
    final isSelected = _selectedTab == label;
    return Padding(
      padding: const EdgeInsets.only(right: URBONTSpacing.sm),
      child: TextButton(
        onPressed: () => setState(() => _selectedTab = label),
        style: TextButton.styleFrom(
          backgroundColor: isSelected ? URBONTColors.accent : Colors.transparent,
          foregroundColor: isSelected ? Colors.white : URBONTColors.textPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: URBONTSpacing.lg,
            vertical: URBONTSpacing.sm,
          ),
        ),
        child: Text(label),
      ),
    );
  }
  
  Widget _buildStatusChip(String status) {
    Color color;
    String label;
    
    switch (status) {
      case 'approved':
        color = URBONTColors.success;
        label = 'Approved';
        break;
      case 'pending':
        color = URBONTColors.warning;
        label = 'Pending';
        break;
      case 'suspended':
        color = URBONTColors.error;
        label = 'Suspended';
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
  
  void _viewDriverProfile(Map<String, dynamic> driver) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(driver['name']),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Email', driver['email']),
              _buildInfoRow('Phone', driver['phone']),
              _buildInfoRow('Rating', '${driver['rating']} ⭐'),
              _buildInfoRow('Total Trips', driver['trips'].toString()),
              _buildInfoRow('Total Earnings', '\$${driver['earnings'].toStringAsFixed(2)}'),
              _buildInfoRow('Status', driver['status'].toUpperCase()),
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
  
  void _approveDriver(Map<String, dynamic> driver) {
    // TODO: Update Supabase
    setState(() {
      driver['status'] = 'approved';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${driver['name']} approved')),
    );
  }
  
  void _suspendDriver(Map<String, dynamic> driver) {
    // TODO: Update Supabase
    setState(() {
      driver['status'] = 'suspended';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${driver['name']} suspended')),
    );
  }
  
  void _reactivateDriver(Map<String, dynamic> driver) {
    // TODO: Update Supabase
    setState(() {
      driver['status'] = 'approved';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${driver['name']} reactivated')),
    );
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
