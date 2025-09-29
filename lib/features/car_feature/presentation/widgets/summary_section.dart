// ignore_for_file: prefer_const_constructors, use_super_parameters

import 'package:flutter/material.dart';

class SummarySection extends StatelessWidget {
  final int rentalDays;
  final double basePrice;
  final double gpsPrice;
  final double cdwPrice;
  final double driverPrice;
  final double insurancePrice;
  final double totalPrice;

  const SummarySection({
    Key? key,
    required this.rentalDays,
    required this.basePrice,
    required this.gpsPrice,
    required this.cdwPrice,
    required this.driverPrice,
    required this.insurancePrice,
    required this.totalPrice,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Summary',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(5),
          ),
          child: rentalDays > 0
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        'Rental Duration: $rentalDays day${rentalDays > 1 ? 's' : ''}'),
                    Text('Base Price: ₵ ${basePrice.toStringAsFixed(2)}'),
                    if (gpsPrice > 0)
                      Text('GPS: ₵ ${gpsPrice.toStringAsFixed(2)}'),
                    if (cdwPrice > 0)
                      Text('CDW: ₵ ${cdwPrice.toStringAsFixed(2)}'),
                    if (driverPrice > 0)
                      Text('Book Driver: ₵ ${driverPrice.toStringAsFixed(2)}'),
                    if (insurancePrice > 0)
                      Text('Insurance: ₵ ${insurancePrice.toStringAsFixed(2)}'),
                    Text(
                      'Total Price: ₵ ${totalPrice.toStringAsFixed(2)}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                )
              : Text(
                  'Please select valid pickup and drop-off times',
                  style: TextStyle(color: Colors.red),
                ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
