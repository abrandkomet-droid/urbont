import 'package:flutter/material.dart';
import '../../core/theme/URBONT_colors.dart';
import '../../core/theme/URBONT_typography.dart';
import '../../core/theme/URBONT_spacing.dart';
import '../../core/services/google_maps_service.dart';

class LocationPickerInput extends StatefulWidget {
  final String label;
  final String hint;
  final IconData icon;
  final Function(PlaceDetails) onLocationSelected;
  final PlaceDetails? initialLocation;
  
  const LocationPickerInput({
    required this.label,
    required this.hint,
    required this.icon,
    required this.onLocationSelected,
    this.initialLocation,
    super.key,
  });
  
  @override
  State<LocationPickerInput> createState() => _LocationPickerInputState();
}

class _LocationPickerInputState extends State<LocationPickerInput> {
  final _controller = TextEditingController();
  final _mapsService = GoogleMapsService();
  List<PlacePrediction> _predictions = [];
  bool _isSearching = false;
  
  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null) {
      _controller.text = widget.initialLocation!.formattedAddress;
    }
  }
  
  Future<void> _searchPlaces(String query) async {
    if (query.isEmpty) {
      setState(() => _predictions = []);
      return;
    }
    
    setState(() => _isSearching = true);
    
    final results = await _mapsService.autocomplete(query);
    
    setState(() {
      _predictions = results;
      _isSearching = false;
    });
  }
  
  Future<void> _selectPlace(PlacePrediction prediction) async {
    final details = await _mapsService.getPlaceDetails(prediction.placeId);
    
    if (details != null) {
      setState(() {
        _controller.text = details.formattedAddress;
        _predictions = [];
      });
      widget.onLocationSelected(details);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: URBONTTypography.label,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _controller,
          onChanged: _searchPlaces,
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: Icon(widget.icon, color: URBONTColors.accent),
            suffixIcon: _isSearching
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: Padding(
                      padding: EdgeInsets.all(12.0),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.md),
              borderSide: const BorderSide(color: URBONTColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.md),
              borderSide: const BorderSide(color: URBONTColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(URBONTRadius.md),
              borderSide: const BorderSide(color: URBONTColors.accent, width: 2),
            ),
          ),
        ),
        
        // Predictions list
        if (_predictions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(URBONTRadius.md),
              border: Border.all(color: URBONTColors.border),
              boxShadow: [URBONTShadows.md],
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _predictions.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final prediction = _predictions[index];
                return ListTile(
                  leading: const Icon(Icons.location_on, color: URBONTColors.accent),
                  title: Text(prediction.mainText, style: URBONTTypography.body),
                  subtitle: Text(prediction.secondaryText, style: URBONTTypography.caption),
                  onTap: () => _selectPlace(prediction),
                );
              },
            ),
          ),
      ],
    );
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
