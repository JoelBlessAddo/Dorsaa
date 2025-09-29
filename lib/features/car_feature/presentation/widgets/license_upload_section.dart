// ignore_for_file: use_super_parameters, prefer_const_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class LicenseUploadSection extends StatelessWidget {
  final TextEditingController licenseController;
  final XFile? licenseFrontImage;
  final XFile? licenseBackImage;
  final Function(bool) onPickImage;

  const LicenseUploadSection({
    Key? key,
    required this.licenseController,
    required this.licenseFrontImage,
    required this.licenseBackImage,
    required this.onPickImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget imagePickerBox(XFile? file, String label, bool isFront) {
      return Expanded(
        child: GestureDetector(
          onTap: () => onPickImage(isFront),
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(5),
            ),
            child: file == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.camera_alt, size: 40, color: Colors.grey),
                      SizedBox(height: 4),
                      Text(label, style: TextStyle(color: Colors.grey)),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: Image.file(File(file.path), fit: BoxFit.cover),
                  ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Driver\'s License',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        TextFormField(
          controller: licenseController,
          decoration: InputDecoration(labelText: 'License Number'),
          validator: (value) => value == null || value.trim().isEmpty
              ? 'Please enter your license number'
              : null,
        ),
        SizedBox(height: 8),
        Text('License Photos (Front and Back):',
            style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 8),
        Row(
          children: [
            imagePickerBox(licenseFrontImage, 'Front of License', true),
            SizedBox(width: 10),
            imagePickerBox(licenseBackImage, 'Back of License', false),
          ],
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
