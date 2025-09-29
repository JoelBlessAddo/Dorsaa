// Modularized version of the BookingTab form, with separate section widgets.

// ignore_for_file: prefer_const_constructors, library_private_types_in_public_api, use_super_parameters
import 'package:car_rental_app/features/car_feature/presentation/widgets/booking_details_section.dart';
import 'package:car_rental_app/features/car_feature/presentation/widgets/extras_section.dart';
import 'package:car_rental_app/features/car_feature/presentation/widgets/license_upload_section.dart';
import 'package:car_rental_app/features/car_feature/presentation/widgets/personal_info_section.dart';
import 'package:car_rental_app/features/car_feature/presentation/widgets/summary_section.dart';
import 'package:car_rental_app/features/car_feature/presentation/widgets/terms_and_confirm_section.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BookingTab extends StatefulWidget {
  const BookingTab({Key? key}) : super(key: key);

  @override
  _BookingTabState createState() => _BookingTabState();
}

class _BookingTabState extends State<BookingTab> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _licenseController = TextEditingController();
  final _pickupDateController = TextEditingController();
  final _dropoffDateController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  XFile? _licenseFrontImage;
  XFile? _licenseBackImage;

  String? _selectedLocation;
  String? _selectedPaymentMethod;
  bool _extraGPS = false;
  bool _extraBabySeat = false;
  bool _bookDriver = false;
  bool _extraInsurance = false;
  bool _termsAccepted = false;

  DateTime _pickupDateTime = DateTime.now();
  DateTime _dropoffDateTime = DateTime.now().add(Duration(days: 1));

  static const _locations = [
    'Accra, Main office',
    'Spintex Branch',
    'East Legon Branch'
  ];
  static const _paymentMethods = ['Cash', 'Mobile Payment'];
  static const double _baseRatePerDay = 50.0;
  static const double _gpsCostPerDay = 5.0;
  static const double _babySeatCostPerDay = 10.0;
  static const double _insuranceCostPerDay = 20.0;
  static const double _driverCostPerDay = 30.0;

  @override
  void initState() {
    super.initState();
    _pickupDateController.text = _formatDateTime(_pickupDateTime);
    _dropoffDateController.text = _formatDateTime(_dropoffDateTime);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _licenseController.dispose();
    _pickupDateController.dispose();
    _dropoffDateController.dispose();
    super.dispose();
  }

  String _formatDateTime(DateTime dt) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '${months[dt.month - 1]} ${dt.day.toString().padLeft(2, '0')}, ${dt.year} ${hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')} $period';
  }

  Future<void> _pickLicenseImage(bool front) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        if (front) {
          _licenseFrontImage = pickedFile;
        } else {
          _licenseBackImage = pickedFile;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final diff = _dropoffDateTime.difference(_pickupDateTime);
    final rentalDays = (diff.isNegative || diff.inMinutes <= 0)
        ? 0
        : ((diff.inMinutes + 1439) ~/ 1440);
    final basePrice = rentalDays * _baseRatePerDay;
    final gpsPrice = _extraGPS ? rentalDays * _gpsCostPerDay : 0.0;
    final cdwPrice = _extraBabySeat ? rentalDays * _babySeatCostPerDay : 0.0;
    final insurancePrice =
        _extraInsurance ? rentalDays * _insuranceCostPerDay : 0.0;
    final driverPrice = _bookDriver ? rentalDays * _driverCostPerDay : 0.0;
    final totalPrice =
        basePrice + gpsPrice + cdwPrice + insurancePrice + driverPrice;

    return Scaffold(
      appBar: AppBar(title: Text('Booking')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            PersonalInfoSection(
              nameController: _nameController,
              emailController: _emailController,
            ),
            LicenseUploadSection(
              licenseController: _licenseController,
              licenseFrontImage: _licenseFrontImage,
              licenseBackImage: _licenseBackImage,
              onPickImage: _pickLicenseImage,
            ),
            BookingDetailsSection(
              pickupDateController: _pickupDateController,
              dropoffDateController: _dropoffDateController,
              pickupDateTime: _pickupDateTime,
              dropoffDateTime: _dropoffDateTime,
              onPickupChanged: (dt) => setState(() {
                _pickupDateTime = dt;
                _pickupDateController.text = _formatDateTime(dt);
                if (_dropoffDateTime.isBefore(dt)) {
                  _dropoffDateTime = dt.add(Duration(hours: 1));
                  _dropoffDateController.text =
                      _formatDateTime(_dropoffDateTime);
                }
              }),
              onDropoffChanged: (dt) => setState(() {
                _dropoffDateTime = dt;
                _dropoffDateController.text = _formatDateTime(dt);
              }),
              locations: _locations,
              selectedLocation: _selectedLocation,
              onLocationChanged: (val) =>
                  setState(() => _selectedLocation = val),
              paymentMethods: _paymentMethods,
              selectedPaymentMethod: _selectedPaymentMethod,
              onPaymentMethodChanged: (val) =>
                  setState(() => _selectedPaymentMethod = val),
            ),
            ExtrasSection(
              gps: _extraGPS,
              babySeat: _extraBabySeat,
              insurance: _extraInsurance,
              bookDriver: _bookDriver,
              onChanged: (gps, baby, ins, driver) => setState(() {
                _extraGPS = gps;
                _extraBabySeat = baby;
                _extraInsurance = ins;
                _bookDriver = driver;
              }),
            ),
            SummarySection(
              rentalDays: rentalDays,
              basePrice: basePrice,
              gpsPrice: gpsPrice,
              cdwPrice: cdwPrice,
              insurancePrice: insurancePrice,
              driverPrice: driverPrice,
              totalPrice: totalPrice,
            ),
            TermsAndConfirmSection(
              termsAccepted: _termsAccepted,
              onTermsChanged: (val) => setState(() => _termsAccepted = val!),
              onConfirm: () {
                if (!_formKey.currentState!.validate()) return;
                if (_licenseFrontImage == null || _licenseBackImage == null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('Upload license front and back.')));
                  return;
                }
                if (!_dropoffDateTime.isAfter(_pickupDateTime)) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('Drop-off must be after pick-up')));
                  return;
                }
                if (!_termsAccepted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Center(
                          child: Text(
                    'Accept terms and conditions to continue',
                    style: TextStyle(color: Colors.red),
                  ))));
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                        'Booking confirmed for ${_nameController.text}!')));
              },
            )
          ],
        ),
      ),
    );
  }
}
