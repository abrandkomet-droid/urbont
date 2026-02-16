import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/URBONT_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_card.dart';

class DetailsScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;
  
  const DetailsScreen({
    required this.bookingData,
    super.key,
  });
  
  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _passengers = 1;
  int _luggage = 0;
  String _vehicleType = 'economy';
  List<String> _amenities = [];
  
  void _continueToPayment() {
    final updatedData = {
      ...widget.bookingData,
      'passengers': _passengers,
      'luggage': _luggage,
      'vehicleType': _vehicleType,
      'amenities': _amenities,
    };
    
    context.push('/passenger/booking/payment', extra: updatedData);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Ride Details',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          Text('How many passengers?', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          // Passengers Counter
          AppCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.person, color: URBONTColors.accent),
                    const SizedBox(width: URBONTSpacing.sm),
                    Text('Passengers', style: URBONTTypography.body),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: _passengers > 1
                          ? () => setState(() => _passengers--)
                          : null,
                      color: URBONTColors.accent,
                    ),
                    Text('$_passengers', style: URBONTTypography.h2),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: _passengers < 6
                          ? () => setState(() => _passengers++)
                          : null,
                      color: URBONTColors.accent,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Luggage Counter
          Text('Luggage', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          AppCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.luggage, color: URBONTColors.accent),
                    const SizedBox(width: URBONTSpacing.sm),
                    Text('Bags', style: URBONTTypography.body),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: _luggage > 0
                          ? () => setState(() => _luggage--)
                          : null,
                      color: URBONTColors.accent,
                    ),
                    Text('$_luggage', style: URBONTTypography.h2),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: _luggage < 5
                          ? () => setState(() => _luggage++)
                          : null,
                      color: URBONTColors.accent,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Vehicle Type
          Text('Vehicle Type', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          _buildVehicleCard(
            type: 'economy',
            title: 'Economy',
            subtitle: 'Comfortable sedan',
            price: '\$45',
            icon: Icons.directions_car,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildVehicleCard(
            type: 'business',
            title: 'Business',
            subtitle: 'Premium sedan',
            price: '\$65',
            icon: Icons.car_rental,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildVehicleCard(
            type: 'suv',
            title: 'SUV',
            subtitle: 'Spacious SUV',
            price: '\$85',
            icon: Icons.airport_shuttle,
          ),
          const SizedBox(height: URBONTSpacing.sm),
          _buildVehicleCard(
            type: 'van',
            title: 'Van',
            subtitle: 'Up to 6 passengers',
            price: '\$105',
            icon: Icons.local_shipping,
          ),
          const SizedBox(height: URBONTSpacing.lg),
          
          // Amenities
          Text('Amenities', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildAmenityChip('WiFi', 'wifi'),
              _buildAmenityChip('Snacks', 'snacks'),
              _buildAmenityChip('Water', 'water'),
              _buildAmenityChip('Phone Charger', 'charger'),
              _buildAmenityChip('Child Seat', 'child_seat'),
              _buildAmenityChip('Wheelchair Access', 'wheelchair'),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [URBONTShadows.lg],
        ),
        child: SafeArea(
          child: PrimaryButton(
            label: 'Continue to Payment',
            onPressed: _continueToPayment,
          ),
        ),
      ),
    );
  }
  
  Widget _buildVehicleCard({
    required String type,
    required String title,
    required String subtitle,
    required String price,
    required IconData icon,
  }) {
    final isSelected = _vehicleType == type;
    
    return AppCard(
      onTap: () => setState(() => _vehicleType = type),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isSelected
                  ? URBONTColors.accent
                  : URBONTColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(URBONTRadius.md),
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : URBONTColors.accent,
              size: 28,
            ),
          ),
          const SizedBox(width: URBONTSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: URBONTTypography.label),
                Text(subtitle, style: URBONTTypography.caption),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: URBONTTypography.h3.copyWith(
                  color: URBONTColors.accent,
                ),
              ),
              if (isSelected)
                const Icon(Icons.check_circle, color: URBONTColors.success, size: 20),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildAmenityChip(String label, String value) {
    final isSelected = _amenities.contains(value);
    
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (selected) {
            _amenities.add(value);
          } else {
            _amenities.remove(value);
          }
        });
      },
      selectedColor: URBONTColors.accent,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : URBONTColors.textPrimary,
      ),
    );
  }
}
