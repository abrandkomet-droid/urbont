import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';

class DriverEnRouteScreen extends StatefulWidget {
  const DriverEnRouteScreen({super.key});
  
  @override
  State<DriverEnRouteScreen> createState() => _DriverEnRouteScreenState();
}

class _DriverEnRouteScreenState extends State<DriverEnRouteScreen> {
  GoogleMapController? _mapController;
  bool _hasArrived = false;
  
  // Mock data
  static const _pickupLocation = LatLng(40.7614, -73.9776);
  static const _currentLocation = LatLng(40.7580, -73.9855);
  final String _passengerName = 'Sarah Johnson';
  final String _pickupAddress = '123 Main St, New York';
  final int _etaMinutes = 5;
  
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
                markerId: const MarkerId('pickup'),
                position: _pickupLocation,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
                infoWindow: const InfoWindow(title: 'Pickup Location'),
              ),
              Marker(
                markerId: const MarkerId('driver'),
                position: _currentLocation,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                infoWindow: const InfoWindow(title: 'You'),
              ),
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          
          // Top Info Card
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
                  const Icon(Icons.navigation, color: URBONTColors.accent, size: 24),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('En Route to Pickup', style: URBONTTypography.label),
                        Text('$_etaMinutes min away', style: URBONTTypography.caption),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Action Card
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Passenger Info
                    Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: URBONTColors.accent.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person, color: URBONTColors.accent, size: 28),
                        ),
                        const SizedBox(width: URBONTSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_passengerName, style: URBONTTypography.h3),
                              Text(_pickupAddress, style: URBONTTypography.caption),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.lg),
                    
                    // Action Buttons
                    if (!_hasArrived) ...[
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton(
                              label: 'Call',
                              icon: Icons.phone,
                              onPressed: () {
                                // TODO: Call passenger
                              },
                            ),
                          ),
                          const SizedBox(width: URBONTSpacing.sm),
                          Expanded(
                            child: SecondaryButton(
                              label: 'Message',
                              icon: Icons.message,
                              onPressed: () {
                                // TODO: Message passenger
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: URBONTSpacing.sm),
                      PrimaryButton(
                        label: 'I\'ve Arrived',
                        onPressed: () {
                          setState(() => _hasArrived = true);
                        },
                      ),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.all(URBONTSpacing.md),
                        decoration: BoxDecoration(
                          color: URBONTColors.success.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(URBONTRadius.md),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle, color: URBONTColors.success),
                            const SizedBox(width: URBONTSpacing.sm),
                            Expanded(
                              child: Text(
                                'Waiting for passenger...',
                                style: URBONTTypography.body.copyWith(
                                  color: URBONTColors.success,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: URBONTSpacing.sm),
                      PrimaryButton(
                        label: 'Start Trip',
                        onPressed: () {
                          context.push('/driver/ride/in-progress');
                        },
                      ),
                    ],
                  ],
                ),
              ),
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
