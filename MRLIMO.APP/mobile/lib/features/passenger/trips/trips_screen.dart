import 'package:flutter/material.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/URBONT_app_bar.dart';
import '../../../shared/widgets/app_card.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});
  
  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: URBONTAppBar(
        title: 'My Trips',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: URBONTColors.accent,
            unselectedLabelColor: URBONTColors.textSecondary,
            indicatorColor: URBONTColors.accent,
            tabs: const [
              Tab(text: 'Upcoming'),
              Tab(text: 'Past'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildUpcomingTrips(),
                _buildPastTrips(),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildUpcomingTrips() {
    return ListView(
      padding: const EdgeInsets.all(URBONTSpacing.md),
      children: [
        _buildTripCard(
          tripType: 'Airport Transfer',
          date: 'Tomorrow, 10:00 AM',
          route: 'JFK Airport → Manhattan',
          status: 'Confirmed',
          statusColor: URBONTColors.success,
          fare: '\$85.00',
        ),
        const SizedBox(height: URBONTSpacing.md),
        _buildTripCard(
          tripType: 'Business Meeting',
          date: 'Feb 20, 2:30 PM',
          route: 'Manhattan → Brooklyn',
          status: 'Scheduled',
          statusColor: URBONTColors.warning,
          fare: '\$45.00',
        ),
      ],
    );
  }
  
  Widget _buildPastTrips() {
    return ListView(
      padding: const EdgeInsets.all(URBONTSpacing.md),
      children: [
        _buildTripCard(
          tripType: 'City Tour',
          date: 'Feb 10, 9:00 AM',
          route: 'Central Park → Times Square',
          status: 'Completed',
          statusColor: URBONTColors.textSecondary,
          fare: '\$65.00',
          showRating: true,
          rating: 5,
        ),
        const SizedBox(height: URBONTSpacing.md),
        _buildTripCard(
          tripType: 'Airport Pickup',
          date: 'Feb 5, 6:00 PM',
          route: 'LaGuardia → Manhattan',
          status: 'Completed',
          statusColor: URBONTColors.textSecondary,
          fare: '\$75.00',
          showRating: true,
          rating: 4,
        ),
      ],
    );
  }
  
  Widget _buildTripCard({
    required String tripType,
    required String date,
    required String route,
    required String status,
    required Color statusColor,
    required String fare,
    bool showRating = false,
    int rating = 0,
  }) {
    return AppCard(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tripType, style: URBONTTypography.h3),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: URBONTSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(URBONTRadius.sm),
                ),
                child: Text(
                  status,
                  style: URBONTTypography.caption.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: URBONTSpacing.sm),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: URBONTColors.textSecondary),
              const SizedBox(width: 4),
              Text(date, style: URBONTTypography.caption),
            ],
          ),
          const SizedBox(height: URBONTSpacing.sm),
          Row(
            children: [
              const Icon(Icons.route, size: 16, color: URBONTColors.accent),
              const SizedBox(width: 4),
              Expanded(
                child: Text(route, style: URBONTTypography.body),
              ),
            ],
          ),
          const SizedBox(height: URBONTSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (showRating)
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      size: 16,
                      color: URBONTColors.warning,
                    ),
                  ),
                )
              else
                const SizedBox(),
              Text(
                fare,
                style: URBONTTypography.h3.copyWith(
                  color: URBONTColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
