import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../../../shared/widgets/app_card.dart';

class RideStatusScreen extends StatefulWidget {
  final String rideId;
  
  const RideStatusScreen({
    required this.rideId,
    super.key,
  });
  
  @override
  State<RideStatusScreen> createState() => _RideStatusScreenState();
}

class _RideStatusScreenState extends State<RideStatusScreen> {
  GoogleMapController? _mapController;
  
  // Mock driver data (TODO: Fetch from Supabase)
  final String _driverName = 'John Smith';
  final String _driverPhoto = ''; // TODO: Add driver photo URL
  final String _carModel = 'Tesla Model 3';
  final String _carPlate = 'ABC-1234';
  final double _driverRating = 4.9;
  final int _etaMinutes = 5;
  
  // Driver location (mock)
  static const _driverLocation = LatLng(40.7580, -73.9855);
  static const _pickupLocation = LatLng(40.7614, -73.9776);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: _pickupLocation,
              zoom: 14,
            ),
            onMapCreated: (controller) => _mapController = controller,
            markers: {
              Marker(
                markerId: const MarkerId('driver'),
                position: _driverLocation,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                infoWindow: const InfoWindow(title: 'Driver'),
              ),
              Marker(
                markerId: const MarkerId('pickup'),
                position: _pickupLocation,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
                infoWindow: const InfoWindow(title: 'Pickup'),
              ),
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          
          // Top Status Bar
          SafeArea(
            child: Container(
              margin: const EdgeInsets.all(URBONTSpacing.md),
              padding: const EdgeInsets.all(URBONTSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(URBONTRadius.lg),
                boxShadow: [URBONTShadows.lg],
              ),
              child: Row(
                children: [
                  const Icon(Icons.access_time, color: URBONTColors.accent, size: 20),
                  const SizedBox(width: URBONTSpacing.sm),
                  Text(
                    'Driver arriving in $_etaMinutes min',
                    style: URBONTTypography.label.copyWith(
                      color: URBONTColors.accent,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Driver Info Card
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(URBONTSpacing.lg),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(URBONTRadius.xl),
                  topRight: Radius.circular(URBONTRadius.xl),
                ),
                boxShadow: [URBONTShadows.lg],
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Driver Info
                    Row(
                      children: [
                        // Driver Photo
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: URBONTColors.accent.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person,
                            color: URBONTColors.accent,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: URBONTSpacing.md),
                        
                        // Driver Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_driverName, style: URBONTTypography.h3),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: URBONTColors.warning, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    _driverRating.toString(),
                                    style: URBONTTypography.body,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$_carModel • $_carPlate',
                                style: URBONTTypography.caption,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.lg),
                    
                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            label: 'Call',
                            icon: Icons.phone,
                            onPressed: () {
                              // TODO: Call driver
                            },
                          ),
                        ),
                        const SizedBox(width: URBONTSpacing.sm),
                        Expanded(
                          child: SecondaryButton(
                            label: 'Message',
                            icon: Icons.message,
                            onPressed: () {
                              // TODO: Message driver
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.sm),
                    
                    // Cancel Button
                    TextButton(
                      onPressed: () {
                        _showCancelDialog();
                      },
                      child: Text(
                        'Cancel Ride',
                        style: URBONTTypography.label.copyWith(
                          color: URBONTColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  void _showCancelDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Ride?', style: URBONTTypography.h3),
        content: Text(
          'Are you sure you want to cancel this ride?',
          style: URBONTTypography.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/passenger/home');
            },
            child: Text(
              'Yes, Cancel',
              style: URBONTTypography.label.copyWith(color: URBONTColors.error),
            ),
          ),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}
