import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';

class RideInProgressScreen extends StatefulWidget {
  final String rideId;
  
  const RideInProgressScreen({
    required this.rideId,
    super.key,
  });
  
  @override
  State<RideInProgressScreen> createState() => _RideInProgressScreenState();
}

class _RideInProgressScreenState extends State<RideInProgressScreen> {
  GoogleMapController? _mapController;
  
  // Mock ride data
  final String _timeElapsed = '12 min';
  final String _distanceRemaining = '3.2 km';
  
  // Route coordinates (mock)
  static const _currentLocation = LatLng(40.7580, -73.9855);
  static const _destination = LatLng(40.7614, -73.9776);
  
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
          
          // SOS Button (Top Right)
          SafeArea(
            child: Positioned(
              top: URBONTSpacing.md,
              right: URBONTSpacing.md,
              child: FloatingActionButton(
                onPressed: _showSOSDialog,
                backgroundColor: URBONTColors.error,
                child: const Icon(Icons.warning, color: Colors.white, size: 32),
              ),
            ),
          ),
          
          // Trip Info (Top Left)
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: URBONTColors.accent, size: 16),
                      const SizedBox(width: 4),
                      Text(_timeElapsed, style: URBONTTypography.label),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.route, color: URBONTColors.accent, size: 16),
                      const SizedBox(width: 4),
                      Text(_distanceRemaining, style: URBONTTypography.label),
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
                    Text(
                      'Ride in Progress',
                      style: URBONTTypography.h3,
                    ),
                    const SizedBox(height: URBONTSpacing.md),
                    
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              // TODO: Call driver
                            },
                            icon: const Icon(Icons.phone),
                            label: const Text('Call Driver'),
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
                              // TODO: Call 911
                            },
                            icon: const Icon(Icons.local_hospital),
                            label: const Text('Call 911'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: URBONTColors.error,
                              side: const BorderSide(color: URBONTColors.error),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ],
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
  
  void _showSOSDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.warning, color: URBONTColors.error),
            const SizedBox(width: URBONTSpacing.sm),
            Text('Emergency SOS', style: URBONTTypography.h3),
          ],
        ),
        content: Text(
          'This will alert emergency services and your trusted contacts. Continue?',
          style: URBONTTypography.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Trigger SOS
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency services have been notified'),
                  backgroundColor: URBONTColors.error,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: URBONTColors.error,
            ),
            child: const Text('Activate SOS'),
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
