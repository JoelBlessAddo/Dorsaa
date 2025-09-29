// ignore_for_file: prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('assets/images/user_avatar.png'),
                ),
                const SizedBox(height: 8),
                const Text('John Doe',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Text('johndoe@email.com'),
                TextButton(onPressed: () {}, child: const Text('Edit Profile')),
              ],
            ),
          ),
          const Divider(),
          ListTile(
              title: const Text('Rental Summary',
                  style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.car_rental),
            title: const Text('Total Rentals Made'),
            trailing: const Text('12'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Past Rentals'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Language & Currency'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Help Center / Contact Support'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.gavel),
            title: const Text('Terms & Conditions'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
              title: const Text('Account Management',
                  style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () async {
              final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

              final confirm = isIOS
                  ? await showCupertinoDialog<bool>(
                      context: context,
                      builder: (context) => CupertinoAlertDialog(
                        title: const Text('Do you want to Logout?'),
                        content: const Text(
                          'Are you sure you want to Logout? This action cannot be undone.',
                        ),
                        actions: [
                          CupertinoDialogAction(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('No'),
                          ),
                          CupertinoDialogAction(
                            isDestructiveAction: true,
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Yes, Logout'),
                          ),
                        ],
                      ),
                    )
                  : await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Do you want to Logout?'),
                        content: const Text(
                          'Are you sure you want to Logout? This action cannot be undone.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('No'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Yes, Logout'),
                          ),
                        ],
                      ),
                    );

              if (confirm == true) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Account logout successfully'),
                  ),
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever),
            title: const Text('Delete Account'),
            onTap: () async {
              final isIOS = Theme.of(context).platform == TargetPlatform.iOS;

              final confirm = isIOS
                  ? await showCupertinoDialog<bool>(
                      context: context,
                      builder: (context) => CupertinoAlertDialog(
                        title: const Text('Delete Account?'),
                        content: const Text(
                          'Are you sure you want to delete account? This action cannot be undone.',
                        ),
                        actions: [
                          CupertinoDialogAction(
                            onPressed: () => Navigator.pop(context, false),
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
                        title: const Text('Delete Account?'),
                        content: const Text(
                          'Are you sure you want to delete account? This action cannot be undone.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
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
                    content: Text('Account successfully deleted'),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
