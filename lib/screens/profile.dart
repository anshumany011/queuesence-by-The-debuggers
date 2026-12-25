import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';
import 'admin.dart';
import 'welcome.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> rename(BuildContext context) async {
    var value = store.name;
    final result = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Change name'),
        content: TextFormField(initialValue: value, autofocus: true, onChanged: (v) => value = v),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(dialog, value), child: const Text('Save')),
        ],
      ),
    );
    if (result != null) store.rename(result);
  }

  Widget row(IconData icon, String label, VoidCallback onTap, [Color? color]) => Column(children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 3),
          leading: Icon(icon, color: color ?? blue),
          title: Text(label, style: ts(17, bold, color ?? white)),
          trailing: const Icon(Icons.chevron_right, color: muted),
          onTap: onTap,
        ),
        const Divider(height: 1, color: line),
      ]);

  @override
  Widget build(BuildContext context) => ListView(children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Profile', style: ts(29, FontWeight.w800)),
            const SizedBox(height: 16),
            Row(children: [
              CircleAvatar(
                  radius: 35,
                  backgroundColor: blue,
                  child: Text(store.name[0].toUpperCase(), style: ts(29, bold, ink))),
              const SizedBox(width: 16),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(store.name, style: ts(24, bold)),
                Text('Student account', style: ts(16, FontWeight.w400, muted)),
              ]),
            ]),
          ]),
        ),
        const Divider(height: 1, color: line),
        row(Icons.person_outline, 'Change name', () => rename(context)),
        row(Icons.verified_user_outlined, 'Admin console', () {
          Navigator.push(context,
              MaterialPageRoute(fullscreenDialog: true, builder: (_) => const AdminScreen()));
        }),
        row(Icons.logout, 'Sign out', () {
          store.leave();
          store.rename('Ana');
          Navigator.pushAndRemoveUntil(
              context, MaterialPageRoute(builder: (_) => const WelcomeScreen()), (_) => false);
        }, red),
        const SizedBox(height: 26),
        Text('QueueSense · Smart Queues. Smarter Campus.',
            textAlign: TextAlign.center, style: ts(13, FontWeight.w500, muted)),
      ]);
}
