import 'package:flutter/material.dart';

class ExtrasSection extends StatelessWidget {
  final bool gps;
  final bool babySeat;
  final bool insurance;
  final bool bookDriver;
  final void Function(bool gps, bool babySeat, bool insurance, bool bookDriver)
      onChanged;

  const ExtrasSection({
    super.key,
    required this.gps,
    required this.babySeat,
    required this.insurance,
    required this.bookDriver,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'Extras',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        CheckboxListTile(
          title: const Text('GPS (+GH₵5/day)'),
          value: gps,
          onChanged: (val) => onChanged(val!, babySeat, insurance, bookDriver),
        ),
        CheckboxListTile(
          title: const Text('Baby Seat (+GH₵10/day)'),
          value: babySeat,
          onChanged: (val) => onChanged(gps, val!, insurance, bookDriver),
        ),
        CheckboxListTile(
          title: const Text('Insurance (+GH₵20/day)'),
          value: insurance,
          onChanged: (val) => onChanged(gps, babySeat, val!, bookDriver),
        ),
        CheckboxListTile(
          title: const Text('Need a driver for your trip? (+GH₵30/day)'),
          value: bookDriver,
          onChanged: (val) => onChanged(gps, babySeat, insurance, val!),
        ),
      ],
    );
  }
}
