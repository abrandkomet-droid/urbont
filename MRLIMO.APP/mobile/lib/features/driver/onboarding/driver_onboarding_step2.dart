import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../../../shared/widgets/app_input.dart';

class DriverOnboardingStep2 extends StatefulWidget {
  final Map<String, dynamic> previousData;
  final Function(Map<String, dynamic>) onNext;
  final VoidCallback onBack;
  
  const DriverOnboardingStep2({
    required this.previousData,
    required this.onNext,
    required this.onBack,
    super.key,
  });
  
  @override
  State<DriverOnboardingStep2> createState() => _DriverOnboardingStep2State();
}

class _DriverOnboardingStep2State extends State<DriverOnboardingStep2> {
  final _formKey = GlobalKey<FormState>();
  final _makeController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _colorController = TextEditingController();
  final _plateController = TextEditingController();
  int _capacity = 4;
  String? _vehiclePhotoPath;
  String? _licensePath;
  String? _insurancePath;
  
  void _uploadVehiclePhoto() {
    setState(() => _vehiclePhotoPath = 'mock_vehicle.jpg');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Vehicle photo upload (TODO: Implement)')),
    );
  }
  
  void _uploadLicense() {
    setState(() => _licensePath = 'mock_license.pdf');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('License upload (TODO: Implement)')),
    );
  }
  
  void _uploadInsurance() {
    setState(() => _insurancePath = 'mock_insurance.pdf');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Insurance upload (TODO: Implement)')),
    );
  }
  
  void _continue() {
    if (_formKey.currentState!.validate()) {
      final data = {
        ...widget.previousData,
        'vehicleMake': _makeController.text,
        'vehicleModel': _modelController.text,
        'vehicleYear': int.parse(_yearController.text),
        'vehicleColor': _colorController.text,
        'vehiclePlate': _plateController.text,
        'vehicleCapacity': _capacity,
        'vehiclePhoto': _vehiclePhotoPath,
        'vehicleLicense': _licensePath,
        'vehicleInsurance': _insurancePath,
      };
      widget.onNext(data);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Driver Registration',
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(URBONTSpacing.lg),
          children: [
            // Progress
            Row(
              children: [
                Expanded(child: Container(height: 4, color: URBONTColors.success)),
                Expanded(child: Container(height: 4, color: URBONTColors.accent)),
                Expanded(child: Container(height: 4, color: URBONTColors.border)),
              ],
            ),
            const SizedBox(height: URBONTSpacing.lg),
            
            Text('Step 2 of 3', style: URBONTTypography.caption),
            const SizedBox(height: URBONTSpacing.sm),
            Text('Vehicle Details', style: URBONTTypography.h2),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Vehicle Photo
            Center(
              child: GestureDetector(
                onTap: _uploadVehiclePhoto,
                child: Container(
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    color: URBONTColors.surface,
                    borderRadius: BorderRadius.circular(URBONTRadius.lg),
                    border: Border.all(color: URBONTColors.accent, width: 2),
                  ),
                  child: _vehiclePhotoPath == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.directions_car, size: 48, color: URBONTColors.accent),
                            const SizedBox(height: URBONTSpacing.sm),
                            Text('Upload Vehicle Photo', style: URBONTTypography.label),
                          ],
                        )
                      : const Icon(Icons.check_circle, size: 48, color: URBONTColors.success),
                ),
              ),
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Make & Model
            Row(
              children: [
                Expanded(
                  child: AppInput(
                    label: 'Make',
                    hint: 'Toyota',
                    controller: _makeController,
                    validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: URBONTSpacing.sm),
                Expanded(
                  child: AppInput(
                    label: 'Model',
                    hint: 'Camry',
                    controller: _modelController,
                    validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Year & Color
            Row(
              children: [
                Expanded(
                  child: AppInput(
                    label: 'Year',
                    hint: '2023',
                    controller: _yearController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value?.isEmpty ?? true) return 'Required';
                      final year = int.tryParse(value!);
                      if (year == null || year < 2000 || year > 2030) {
                        return 'Invalid year';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: URBONTSpacing.sm),
                Expanded(
                  child: AppInput(
                    label: 'Color',
                    hint: 'Black',
                    controller: _colorController,
                    validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Plate
            AppInput(
              label: 'License Plate',
              hint: 'ABC-1234',
              controller: _plateController,
              validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: URBONTSpacing.md),
            
            // Capacity
            Text('Passenger Capacity', style: URBONTTypography.label),
            const SizedBox(height: URBONTSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: _capacity > 2 ? () => setState(() => _capacity--) : null,
                  color: URBONTColors.accent,
                ),
                Text('$_capacity seats', style: URBONTTypography.h2),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: _capacity < 8 ? () => setState(() => _capacity++) : null,
                  color: URBONTColors.accent,
                ),
              ],
            ),
            const SizedBox(height: URBONTSpacing.xl),
            
            // Documents
            Text('Vehicle Documents', style: URBONTTypography.h3),
            const SizedBox(height: URBONTSpacing.md),
            
            SecondaryButton(
              label: _licensePath == null ? 'Upload Registration' : 'Registration Uploaded ✓',
              icon: Icons.description,
              onPressed: _uploadLicense,
            ),
            const SizedBox(height: URBONTSpacing.sm),
            SecondaryButton(
              label: _insurancePath == null ? 'Upload Insurance' : 'Insurance Uploaded ✓',
              icon: Icons.shield,
              onPressed: _uploadInsurance,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [URBONTShadows.lg],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryButton(
                label: 'Continue',
                onPressed: _continue,
              ),
              const SizedBox(height: URBONTSpacing.sm),
              TextButton(
                onPressed: widget.onBack,
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _colorController.dispose();
    _plateController.dispose();
    super.dispose();
  }
}
