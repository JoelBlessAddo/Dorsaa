// ignore_for_file: use_build_context_synchronously, prefer_const_constructors, use_super_parameters, deprecated_member_use

import 'package:flutter/material.dart';

class BookingDetailsSection extends StatelessWidget {
  final TextEditingController pickupDateController;
  final TextEditingController dropoffDateController;
  final DateTime pickupDateTime;
  final DateTime dropoffDateTime;
  final void Function(DateTime) onPickupChanged;
  final void Function(DateTime) onDropoffChanged;
  final List<String> locations;
  final String? selectedLocation;
  final void Function(String?) onLocationChanged;
  final List<String> paymentMethods;
  final String? selectedPaymentMethod;
  final void Function(String?) onPaymentMethodChanged;

  const BookingDetailsSection({
    Key? key,
    required this.pickupDateController,
    required this.dropoffDateController,
    required this.pickupDateTime,
    required this.dropoffDateTime,
    required this.onPickupChanged,
    required this.onDropoffChanged,
    required this.locations,
    required this.selectedLocation,
    required this.onLocationChanged,
    required this.paymentMethods,
    required this.selectedPaymentMethod,
    required this.onPaymentMethodChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Booking Details',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        TextFormField(
          controller: pickupDateController,
          decoration: InputDecoration(labelText: 'Pickup Date & Time'),
          readOnly: true,
          onTap: () async {
            final now = DateTime.now();
            final pickedDate = await showDatePicker(
              context: context,
              initialDate: pickupDateTime,
              firstDate: now,
              lastDate: DateTime(now.year + 2),
            );
            if (pickedDate == null) return;
            final pickedTime = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.fromDateTime(pickupDateTime),
            );
            if (pickedTime == null) return;
            final combined = DateTime(
              pickedDate.year,
              pickedDate.month,
              pickedDate.day,
              pickedTime.hour,
              pickedTime.minute,
            );
            onPickupChanged(combined);
          },
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: dropoffDateController,
          decoration: InputDecoration(labelText: 'Drop-off Date & Time'),
          readOnly: true,
          onTap: () async {
            final pickedDate = await showDatePicker(
              context: context,
              initialDate: dropoffDateTime,
              firstDate: pickupDateTime,
              lastDate: DateTime(DateTime.now().year + 2),
            );
            if (pickedDate == null) return;
            final pickedTime = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.fromDateTime(dropoffDateTime),
            );
            if (pickedTime == null) return;
            final combined = DateTime(
              pickedDate.year,
              pickedDate.month,
              pickedDate.day,
              pickedTime.hour,
              pickedTime.minute,
            );
            onDropoffChanged(combined);
          },
        ),
        SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(labelText: 'Pickup Location'),
          value: selectedLocation,
          items: locations
              .map((loc) => DropdownMenuItem(value: loc, child: Text(loc)))
              .toList(),
          onChanged: onLocationChanged,
          validator: (val) => val == null ? 'Please select a location' : null,
        ),
        SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(labelText: 'Payment Method'),
          value: selectedPaymentMethod,
          items: paymentMethods
              .map((method) =>
                  DropdownMenuItem(value: method, child: Text(method)))
              .toList(),
          onChanged: onPaymentMethodChanged,
          validator: (val) =>
              val == null ? 'Please select a payment method' : null,
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
