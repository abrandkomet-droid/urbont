import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/URBONT_colors.dart';
import '../../../core/theme/URBONT_typography.dart';
import '../../../core/theme/URBONT_spacing.dart';
import '../../../shared/widgets/URBONT_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/app_input.dart';

class ScheduleScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;
  
  const ScheduleScreen({
    required this.bookingData,
    super.key,
  });
  
  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  DateTime? _pickupDate;
  TimeOfDay? _pickupTime;
  DateTime? _returnDate;
  TimeOfDay? _returnTime;
  final _flightNumberController = TextEditingController();
  
  bool get _isRoundTrip => widget.bookingData['tripType'] == 'round_trip';
  bool get _isAirport => widget.bookingData['tripType'] == 'airport';
  
  Future<void> _selectPickupDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date != null) {
      setState(() => _pickupDate = date);
    }
  }
  
  Future<void> _selectPickupTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (time != null) {
      setState(() => _pickupTime = time);
    }
  }
  
  Future<void> _selectReturnDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _pickupDate ?? DateTime.now(),
      firstDate: _pickupDate ?? DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date != null) {
      setState(() => _returnDate = date);
    }
  }
  
  Future<void> _selectReturnTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (time != null) {
      setState(() => _returnTime = time);
    }
  }
  
  void _continueToDetails() {
    if (_pickupDate == null || _pickupTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select pickup date and time')),
      );
      return;
    }
    
    if (_isRoundTrip && (_returnDate == null || _returnTime == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select return date and time')),
      );
      return;
    }
    
    final updatedData = {
      ...widget.bookingData,
      'pickupDate': _pickupDate,
      'pickupTime': _pickupTime,
      'returnDate': _returnDate,
      'returnTime': _returnTime,
      'flightNumber': _flightNumberController.text.trim(),
    };
    
    context.push('/passenger/booking/details', extra: updatedData);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Schedule',
        showBackButton: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        children: [
          Text('When do you need a ride?', style: URBONTTypography.h2),
          const SizedBox(height: URBONTSpacing.md),
          
          // Pickup Date & Time
          Text('Pickup', style: URBONTTypography.h3),
          const SizedBox(height: URBONTSpacing.sm),
          
          Row(
            children: [
              Expanded(
                child: _buildDateTimeCard(
                  icon: Icons.calendar_today,
                  label: 'Date',
                  value: _pickupDate != null
                      ? '${_pickupDate!.month}/${_pickupDate!.day}/${_pickupDate!.year}'
                      : 'Select date',
                  onTap: _selectPickupDate,
                ),
              ),
              const SizedBox(width: URBONTSpacing.sm),
              Expanded(
                child: _buildDateTimeCard(
                  icon: Icons.access_time,
                  label: 'Time',
                  value: _pickupTime != null
                      ? '${_pickupTime!.hour}:${_pickupTime!.minute.toString().padLeft(2, '0')}'
                      : 'Select time',
                  onTap: _selectPickupTime,
                ),
              ),
            ],
          ),
          
          // Return Date & Time (for round trip)
          if (_isRoundTrip) ...[
            const SizedBox(height: URBONTSpacing.lg),
            Text('Return', style: URBONTTypography.h3),
            const SizedBox(height: URBONTSpacing.sm),
            
            Row(
              children: [
                Expanded(
                  child: _buildDateTimeCard(
                    icon: Icons.calendar_today,
                    label: 'Date',
                    value: _returnDate != null
                        ? '${_returnDate!.month}/${_returnDate!.day}/${_returnDate!.year}'
                        : 'Select date',
                    onTap: _selectReturnDate,
                  ),
                ),
                const SizedBox(width: URBONTSpacing.sm),
                Expanded(
                  child: _buildDateTimeCard(
                    icon: Icons.access_time,
                    label: 'Time',
                    value: _returnTime != null
                        ? '${_returnTime!.hour}:${_returnTime!.minute.toString().padLeft(2, '0')}'
                        : 'Select time',
                    onTap: _selectReturnTime,
                  ),
                ),
              ],
            ),
          ],
          
          // Flight Number (for airport trips)
          if (_isAirport) ...[
            const SizedBox(height: URBONTSpacing.lg),
            Text('Flight Information', style: URBONTTypography.h3),
            const SizedBox(height: URBONTSpacing.sm),
            
            AppInput(
              label: 'Flight Number (Optional)',
              hint: 'e.g. AA1234',
              controller: _flightNumberController,
              prefixIcon: const Icon(Icons.flight),
            ),
            
            const SizedBox(height: URBONTSpacing.sm),
            Container(
              padding: const EdgeInsets.all(URBONTSpacing.md),
              decoration: BoxDecoration(
                color: URBONTColors.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(URBONTRadius.md),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: URBONTColors.accent, size: 20),
                  const SizedBox(width: URBONTSpacing.sm),
                  Expanded(
                    child: Text(
                      'We\'ll track your flight and adjust pickup time automatically',
                      style: URBONTTypography.caption.copyWith(
                        color: URBONTColors.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
            label: 'Continue',
            onPressed: _continueToDetails,
          ),
        ),
      ),
    );
  }
  
  Widget _buildDateTimeCard({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(URBONTRadius.md),
      child: Container(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        decoration: BoxDecoration(
          border: Border.all(color: URBONTColors.border),
          borderRadius: BorderRadius.circular(URBONTRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: URBONTColors.accent),
                const SizedBox(width: 4),
                Text(label, style: URBONTTypography.caption),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: URBONTTypography.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _flightNumberController.dispose();
    super.dispose();
  }
}
