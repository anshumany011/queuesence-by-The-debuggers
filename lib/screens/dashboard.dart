import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';

/// Student dashboard and service selection.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onJoined});
  final VoidCallback onJoined;

  @override
  Widget build(BuildContext context) {
    final best = store.shortest;
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text('QueueSense', style: ts(29, FontWeight.w800)),
      const SizedBox(height: 18),
      Text('Hi, ${store.name}', style: ts(18, bold, muted)),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(22)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${store.totalWaiting}', style: ts(42, FontWeight.w800)),
          Text('students waiting across campus right now', style: ts(15, FontWeight.w400, muted)),
          const SizedBox(height: 14),
          Text('Shortest wait: ${best.name}, about ${best.waitFor(best.waiting.length)} min',
              style: ts(16, bold, blue)),
        ]),
      ),
      const SizedBox(height: 28),
      Text('Campus services', style: ts(18, bold)),
      const SizedBox(height: 12),
      for (final s in store.services)
        Container(
          margin: const EdgeInsets.only(bottom: 13),
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
              border: Border.all(color: line), borderRadius: BorderRadius.circular(18)),
          child: Row(children: [
            photo(s.image, width: 73, height: 73, radius: 11),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: ts(17, bold)),
                Text('${s.waiting.length} waiting · ~${s.waitFor(s.waiting.length)} min',
                    style: ts(13, FontWeight.w600, muted)),
                const SizedBox(height: 8),
                chip('Serving ${s.token(s.current)}'),
              ]),
            ),
            const SizedBox(width: 8),
            FilledButton(
              style: FilledButton.styleFrom(
                  minimumSize: const Size(56, 35),
                  padding: const EdgeInsets.symmetric(horizontal: 14)),
              onPressed: () {
                if (!store.join(s)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('You already have a token')));
                }
                onJoined();
              },
              child: const Text('Join'),
            ),
          ]),
        ),
    ]);
  }
}
