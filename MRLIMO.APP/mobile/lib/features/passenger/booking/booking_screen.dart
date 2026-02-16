import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../core/services/google_maps_service.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});
  
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  GoogleMapController? _mapController;
  final _googleMapsService = GoogleMapsService();
  
  // Location data
  PlaceDetails? _pickupLocation;
  PlaceDetails? _dropoffLocation;
  final _pickupController = TextEditingController();
  final _dropoffController = TextEditingController();
  List<PlacePrediction> _pickupPredictions = [];
  List<PlacePrediction> _dropoffPredictions = [];
  bool _isSearchingPickup = false;
  bool _isSearchingDropoff = false;
  
  // Trip type
  String _tripType = 'one_way';
  
  // Map markers
  Set<Marker> _markers = {};
  
  // Initial camera position (New York)
  static const _initialPosition = CameraPosition(
    target: LatLng(40.7128, -74.0060),
    zoom: 12,
  );
  
  @override
  void initState() {
    super.initState();
  }
  
  Future<void> _searchPickupPlaces(String query) async {
    if (query.isEmpty) {
      setState(() => _pickupPredictions = []);
      return;
    }
    
    setState(() => _isSearchingPickup = true);
    final results = await _googleMapsService.autocomplete(query);
    setState(() {
      _pickupPredictions = results;
      _isSearchingPickup = false;
    });
  }
  
  Future<void> _searchDropoffPlaces(String query) async {
    if (query.isEmpty) {
      setState(() => _dropoffPredictions = []);
      return;
    }
    
    setState(() => _isSearchingDropoff = true);
    final results = await _googleMapsService.autocomplete(query);
    setState(() {
      _dropoffPredictions = results;
      _isSearchingDropoff = false;
    });
  }
  
  Future<void> _selectPickupPlace(PlacePrediction prediction) async {
    final details = await _googleMapsService.getPlaceDetails(prediction.placeId);
    
    if (details != null) {
      setState(() {
        _pickupLocation = details;
        _pickupController.text = details.formattedAddress;
        _pickupPredictions = [];
      });
      
      _updateMarkers();
      _animateToLocation(details.location);
    }
  }
  
  Future<void> _selectDropoffPlace(PlacePrediction prediction) async {
    final details = await _googleMapsService.getPlaceDetails(prediction.placeId);
    
    if (details != null) {
      setState(() {
        _dropoffLocation = details;
        _dropoffController.text = details.formattedAddress;
        _dropoffPredictions = [];
      });
      
      _updateMarkers();
      if (_pickupLocation != null) {
        _fitBothLocations();
      } else {
        _animateToLocation(details.location);
      }
    }
  }
  
  void _updateMarkers() {
    final markers = <Marker>{};
    
    if (_pickupLocation != null) {
      markers.add(Marker(
        markerId: const MarkerId('pickup'),
        position: _pickupLocation!.location,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: InfoWindow(title: 'Pickup', snippet: _pickupLocation!.formattedAddress),
      ));
    }
    
    if (_dropoffLocation != null) {
      markers.add(Marker(
        markerId: const MarkerId('dropoff'),
        position: _dropoffLocation!.location,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(title: 'Dropoff', snippet: _dropoffLocation!.formattedAddress),
      ));
    }
    
    setState(() => _markers = markers);
  }
  
  void _animateToLocation(LatLng location) {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: location, zoom: 15),
      ),
    );
  }
  
  void _fitBothLocations() {
    if (_pickupLocation != null && _dropoffLocation != null) {
      final bounds = LatLngBounds(
        southwest: LatLng(
          _pickupLocation!.location.latitude < _dropoffLocation!.location.latitude
              ? _pickupLocation!.location.latitude
              : _dropoffLocation!.location.latitude,
          _pickupLocation!.location.longitude < _dropoffLocation!.location.longitude
              ? _pickupLocation!.location.longitude
              : _dropoffLocation!.location.longitude,
        ),
        northeast: LatLng(
          _pickupLocation!.location.latitude > _dropoffLocation!.location.latitude
              ? _pickupLocation!.location.latitude
              : _dropoffLocation!.location.latitude,
          _pickupLocation!.location.longitude > _dropoffLocation!.location.longitude
              ? _pickupLocation!.location.longitude
              : _dropoffLocation!.location.longitude,
        ),
      );
      
      _mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
    }
  }
  
  void _continueToSchedule() {
    if (_pickupLocation == null || _dropoffLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select pickup and dropoff locations')),
      );
      return;
    }
    
    context.push('/passenger/booking/schedule', extra: {
      'pickupLocation': _pickupLocation,
      'dropoffLocation': _dropoffLocation,
      'tripType': _tripType,
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: _initialPosition,
            onMapCreated: (controller) => _mapController = controller,
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          
          // Top UI
          SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(URBONTSpacing.md),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () => context.pop(),
                          ),
                          Expanded(
                            child: Text(
                              'Book a Ride',
                              style: URBONTTypography.h2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: URBONTSpacing.md),
                      
                      // Trip Type Selector
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildTripTypeChip('One Way', 'one_way'),
                            const SizedBox(width: 8),
                            _buildTripTypeChip('Round Trip', 'round_trip'),
                            const SizedBox(width: 8),
                            _buildTripTypeChip('Hourly', 'hourly'),
                            const SizedBox(width: 8),
                            _buildTripTypeChip('Airport', 'airport'),
                          ],
                        ),
                      ),
                      const SizedBox(height: URBONTSpacing.md),
                      
                      // Pickup Location
                      _buildLocationInput(
                        controller: _pickupController,
                        hint: 'Pickup location',
                        icon: Icons.my_location,
                        predictions: _pickupPredictions,
                        isSearching: _isSearchingPickup,
                        onChanged: _searchPickupPlaces,
                        onSelectPrediction: _selectPickupPlace,
                      ),
                      const SizedBox(height: URBONTSpacing.sm),
                      
                      // Dropoff Location
                      _buildLocationInput(
                        controller: _dropoffController,
                        hint: 'Dropoff location',
                        icon: Icons.location_on,
                        predictions: _dropoffPredictions,
                        isSearching: _isSearchingDropoff,
                        onChanged: _searchDropoffPlaces,
                        onSelectPrediction: _selectDropoffPlace,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Continue Button
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(URBONTSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [URBONTShadows.lg],
              ),
              child: SafeArea(
                child: PrimaryButton(
                  label: 'Continue',
                  onPressed: _continueToSchedule,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTripTypeChip(String label, String value) {
    final isSelected = _tripType == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) setState(() => _tripType = value);
      },
      selectedColor: URBONTColors.accent,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : URBONTColors.textPrimary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
  
  Widget _buildLocationInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required List<PlacePrediction> predictions,
    required bool isSearching,
    required Function(String) onChanged,
    required Function(PlacePrediction) onSelectPrediction,
  }) {
    return Column(
      children: [
        TextField(
          controller: controller,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: URBONTColors.accent),
            suffixIcon: isSearching
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
            filled: true,
            fillColor: URBONTColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.md),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        
        // Predictions dropdown
        if (predictions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(URBONTRadius.md),
              boxShadow: [URBONTShadows.md],
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: predictions.length > 5 ? 5 : predictions.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final prediction = predictions[index];
                return ListTile(
                  leading: const Icon(Icons.location_on, color: URBONTColors.accent, size: 20),
                  title: Text(prediction.mainText, style: URBONTTypography.body),
                  subtitle: Text(prediction.secondaryText, style: URBONTTypography.caption),
                  onTap: () => onSelectPrediction(prediction),
                );
              },
            ),
          ),
      ],
    );
  }
  
  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    _mapController?.dispose();
    super.dispose();
  }
}
