// ignore_for_file: use_super_parameters, prefer_const_constructors

import 'package:flutter/material.dart';

class TermsAndConfirmSection extends StatelessWidget {
  final bool termsAccepted;
  final void Function(bool?) onTermsChanged;
  final VoidCallback onConfirm;

  const TermsAndConfirmSection({
    Key? key,
    required this.termsAccepted,
    required this.onTermsChanged,
    required this.onConfirm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CheckboxListTile(
          title: Text('I agree to the Terms and Conditions'),
          value: termsAccepted,
          onChanged: onTermsChanged,
        ),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onConfirm,
            child: Text('Confirm Booking'),
          ),
        ),
      ],
    );
  }
}
