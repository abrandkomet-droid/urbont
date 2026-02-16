import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/primary_button.dart';

class DriverTripInProgressScreen extends StatefulWidget {
  const DriverTripInProgressScreen({super.key});
  
  @override
  State<DriverTripInProgressScreen> createState() => _DriverTripInProgressScreenState();
}

class _DriverTripInProgressScreenState extends State<DriverTripInProgressScreen> {
  GoogleMapController? _mapController;
  
  // Mock data
  static const _currentLocation = LatLng(40.7580, -73.9855);
  static const _destination = LatLng(40.7614, -73.9776);
  final String _timeElapsed = '8 min';
  final String _distanceRemaining = '1.2 km';
  final double _estimatedFare = 18.50;
  
  void _endTrip() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('End Trip?', style: URBONTTypography.h3),
        content: Text(
          'Are you sure you want to end this trip?',
          style: URBONTTypography.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.push('/driver/ride/complete');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: URBONTColors.success,
            ),
            child: const Text('End Trip'),
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full Map
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: _currentLocation,
              zoom: 14,
            ),
            onMapCreated: (controller) => _mapController = controller,
            markers: {
              Marker(
                markerId: const MarkerId('current'),
                position: _currentLocation,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                infoWindow: const InfoWindow(title: 'Current Location'),
              ),
              Marker(
                markerId: const MarkerId('destination'),
                position: _destination,
                icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                infoWindow: const InfoWindow(title: 'Destination'),
              ),
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          
          // Top Info
          SafeArea(
            child: Container(
              margin: const EdgeInsets.all(URBONTSpacing.md),
              padding: const EdgeInsets.all(URBONTSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(URBONTRadius.lg),
                boxShadow: [URBONTShadows.lg],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: URBONTColors.accent, size: 16),
                          const SizedBox(width: 4),
                          Text(_timeElapsed, style: URBONTTypography.label),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.route, color: URBONTColors.accent, size: 16),
                          const SizedBox(width: 4),
                          Text(_distanceRemaining, style: URBONTTypography.label),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.attach_money, color: URBONTColors.success, size: 16),
                          Text(
                            _estimatedFare.toStringAsFixed(2),
                            style: URBONTTypography.label.copyWith(
                              color: URBONTColors.success,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Actions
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
                    Text('Trip in Progress', style: URBONTTypography.h3),
                    const SizedBox(height: URBONTSpacing.md),
                    
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              // TODO: Call passenger
                            },
                            icon: const Icon(Icons.phone),
                            label: const Text('Call'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: URBONTColors.accent,
                              side: const BorderSide(color: URBONTColors.accent),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: URBONTSpacing.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              // TODO: Report issue
                            },
                            icon: const Icon(Icons.report_problem),
                            label: const Text('Issue'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: URBONTColors.warning,
                              side: const BorderSide(color: URBONTColors.warning),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: URBONTSpacing.sm),
                    
                    PrimaryButton(
                      label: 'End Trip',
                      onPressed: _endTrip,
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
  
  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}
