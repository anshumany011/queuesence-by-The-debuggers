import 'package:flutter/material.dart';
import '../theme.dart';
import 'auth.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void open(bool register) => Navigator.push(
        context, MaterialPageRoute(builder: (_) => AuthScreen(register: register)));
    Widget dark(String label, bool register) => Expanded(
          child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: card, foregroundColor: white),
            onPressed: () => open(register),
            child: Text(label),
          ),
        );
    return Scaffold(
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 62, 20, 16), children: [
          photo('campus', width: double.infinity),
          const SizedBox(height: 28),
          Row(children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(13)),
              child: const Icon(Icons.confirmation_number_outlined, color: ink),
            ),
            const SizedBox(width: 13),
            Text('QueueSense', style: ts(28, bold)),
          ]),
          const SizedBox(height: 18),
          Text('Smart Queues.\nSmarter Campus.', style: ts(41, FontWeight.w800).copyWith(height: 1)),
          const SizedBox(height: 14),
          Text("Join college counters from your phone, get a token and know exactly how long you'll wait.",
              style: ts(16, FontWeight.w400, muted)),
          const SizedBox(height: 16),
          FilledButton.icon(
              onPressed: () => open(true),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Get started')),
          const SizedBox(height: 10),
          Row(children: [dark('Log in', false), const SizedBox(width: 10), dark('Sign up', true)]),
        ]),
      ),
    );
  }
}
