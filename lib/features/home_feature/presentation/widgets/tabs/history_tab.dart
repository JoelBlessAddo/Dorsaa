// ignore_for_file: unused_import, prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io';

class RentalModel {
  final String car;
  final ImageProvider image;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final double amount;
  final String pickupLocation;
  final String dropoffLocation;
  final String paymentMethod;

  RentalModel({
    required this.car,
    required this.image,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.amount,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.paymentMethod,
  });
}

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  List<RentalModel> allRentals = [];
  List<RentalModel> filteredRentals = [];
  String searchQuery = '';
  String sortOption = 'Newest';
  String selectedStatus = 'All';
  File? uploadedFile;

  @override
  void initState() {
    super.initState();
    allRentals = [
      RentalModel(
        car: 'Tesla Model Y',
        image: AssetImage('assets/images/subaru.jpg'),
        startDate: DateTime(2025, 5, 1),
        endDate: DateTime(2025, 5, 5),
        status: 'Upcoming',
        amount: 450.00,
        pickupLocation: 'Accra',
        dropoffLocation: 'Kumasi',
        paymentMethod: 'Visa',
      ),
      RentalModel(
        car: 'Toyota Corolla',
        image: AssetImage('assets/images/subaru.jpg'),
        startDate: DateTime(2025, 4, 10),
        endDate: DateTime(2025, 4, 12),
        status: 'Completed',
        amount: 120.00,
        pickupLocation: 'Tema',
        dropoffLocation: 'Takoradi',
        paymentMethod: 'MasterCard',
      ),
      RentalModel(
        car: 'Nissan Rogue',
        image: AssetImage('assets/images/subaru.jpg'),
        startDate: DateTime(2025, 4, 20),
        endDate: DateTime(2025, 4, 22),
        status: 'Cancelled',
        amount: 150.00,
        pickupLocation: 'Ho',
        dropoffLocation: 'Cape Coast',
        paymentMethod: 'Mobile Money',
      ),
    ];
    _applyFilters();
  }

  void _applyFilters() {
    filteredRentals = allRentals
        .where(
          (r) =>
              r.car.toLowerCase().contains(searchQuery.toLowerCase()) &&
              (selectedStatus == 'All' || r.status == selectedStatus),
        )
        .toList();

    if (sortOption == 'Price High-Low') {
      filteredRentals.sort((a, b) => b.amount.compareTo(a.amount));
    } else if (sortOption == 'Price Low-High') {
      filteredRentals.sort((a, b) => a.amount.compareTo(b.amount));
    } else if (sortOption == 'Newest') {
      filteredRentals.sort((a, b) => b.startDate.compareTo(a.startDate));
    } else if (sortOption == 'Oldest') {
      filteredRentals.sort((a, b) => a.startDate.compareTo(b.startDate));
    }

    setState(() {});
  }

  // Future<void> _pickFile() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles();
  //   if (result != null && result.files.single.path != null) {
  //     setState(() {
  //       uploadedFile = File(result.files.single.path!);
  //     });
  //   }
  // }

  void _showDetails(RentalModel rental) {
    Future.microtask(() {
      if (!mounted) return;
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            shrinkWrap: true,
            children: [
              Center(
                child: Text(
                  rental.car,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Image(image: rental.image, height: 150),
              Text(
                'Rental Period: ${DateFormat.yMMMd().format(rental.startDate)} - ${DateFormat.yMMMd().format(rental.endDate)}',
              ),
              Text('Pickup: ${rental.pickupLocation}'),
              Text('Drop-off: ${rental.dropoffLocation}'),
              const Divider(),
              const Text('Rental Cost Breakdown:'),
              const Text('Base: \$300'),
              const Text('Tax: \$50'),
              const Text('Insurance: \$100'),
              Text('Payment Method: ${rental.paymentMethod}'),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Book Again'),
                  ),
                  ElevatedButton(
                    onPressed: () => _generateInvoice(rental),
                    child: const Text('Download Invoice'),
                  ),
                ],
              ),
              if (rental.status != 'Completed' &&
                  rental.status != 'Cancelled') ...[
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Cancel Booking'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () async {
                    final isIOS =
                        Theme.of(context).platform == TargetPlatform.iOS;

                    final confirm = isIOS
                        ? await showCupertinoDialog<bool>(
                            context: context,
                            builder: (context) => CupertinoAlertDialog(
                              title: const Text('Cancel Booking?'),
                              content: const Text(
                                'Are you sure you want to cancel this booking? This action cannot be undone.',
                              ),
                              actions: [
                                CupertinoDialogAction(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('No'),
                                ),
                                CupertinoDialogAction(
                                  isDestructiveAction: true,
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Yes, Cancel'),
                                ),
                              ],
                            ),
                          )
                        : await showDialog<bool>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Cancel Booking?'),
                              content: const Text(
                                'Are you sure you want to cancel this booking? This action cannot be undone.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: const Text('No'),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Yes, Cancel'),
                                ),
                              ],
                            ),
                          );

                    if (confirm == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Booking has been cancelled'),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 20),
                const Text('Rate & Review'),
                TextFormField(
                  maxLines: 3,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Write your review...',
                  ),
                ),
                const SizedBox(height: 10),
                if (uploadedFile != null)
                  Text('File: ${uploadedFile!.path.split('/').last}'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Submit Review'),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }

  Future<void> _generateInvoice(RentalModel rental) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Rental Invoice', style: pw.TextStyle(fontSize: 24)),
            pw.Divider(),
            pw.Text('Car: ${rental.car}'),
            pw.Text(
              'Rental Period: ${DateFormat.yMMMd().format(rental.startDate)} - ${DateFormat.yMMMd().format(rental.endDate)}',
            ),
            pw.Text('Pickup Location: ${rental.pickupLocation}'),
            pw.Text('Drop-off Location: ${rental.dropoffLocation}'),
            pw.Text('Amount Paid: \$${rental.amount}'),
            pw.Text('Payment Method: ${rental.paymentMethod}'),
          ],
        ),
      ),
    );
    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'Search by Car Name',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            searchQuery = value;
            _applyFilters();
          },
        ),
        const SizedBox(height: 10),
        DropdownButton<String>(
          value: selectedStatus,
          isExpanded: true,
          items: ['All', 'Upcoming', 'Ongoing', 'Completed', 'Cancelled']
              .map(
                (status) =>
                    DropdownMenuItem(value: status, child: Text(status)),
              )
              .toList(),
          onChanged: (value) {
            selectedStatus = value!;
            _applyFilters();
          },
        ),
        const SizedBox(height: 10),
        DropdownButton<String>(
          value: sortOption,
          isExpanded: true,
          items: const [
            DropdownMenuItem(value: 'Newest', child: Text('Newest')),
            DropdownMenuItem(value: 'Oldest', child: Text('Oldest')),
            DropdownMenuItem(
              value: 'Price High-Low',
              child: Text('Price High-Low'),
            ),
            DropdownMenuItem(
              value: 'Price Low-High',
              child: Text('Price Low-High'),
            ),
          ],
          onChanged: (value) {
            sortOption = value!;
            _applyFilters();
          },
        ),
        const SizedBox(height: 10),
        ...filteredRentals.map(
          (rental) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Image(image: rental.image, width: 50, height: 50),
              title: Text(rental.car),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Rental Period: ${DateFormat.yMMMd().format(rental.startDate)} - ${DateFormat.yMMMd().format(rental.endDate)}',
                  ),
                  Text('Status: ${rental.status}'),
                  Text('Amount Paid: \$${rental.amount}'),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: () => _showDetails(rental),
                child: const Text('View Details'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
