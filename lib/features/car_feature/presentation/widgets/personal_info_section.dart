// ignore_for_file: use_super_parameters, prefer_const_constructors

import 'package:flutter/material.dart';
class PersonalInfoSection extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;

  const PersonalInfoSection({
    Key? key,
    required this.nameController,
    required this.emailController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Personal Information',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        TextFormField(
          controller: nameController,
          decoration: InputDecoration(labelText: 'Full Name'),
          validator: (value) => value == null || value.trim().isEmpty
              ? 'Please enter your name'
              : null,
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: emailController,
          decoration: InputDecoration(labelText: 'Email'),
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your email';
            }
            if (!value.contains('@') || !value.contains('.')) {
              return 'Please enter a valid email address';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
