import 'package:flutter/material.dart';

class BookingDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const BookingDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Booking Details'),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
      leadingWidth: 70.0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 16.0);
}
