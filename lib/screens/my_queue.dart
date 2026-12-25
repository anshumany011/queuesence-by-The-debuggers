import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';

class MyQueueScreen extends StatelessWidget {
  const MyQueueScreen({super.key, required this.onBrowse});
  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final t = store.ticket;
    final ahead = t == null ? 0 : t.number - t.service.current - 1;
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text('My queue', style: ts(29, FontWeight.w800)),
      const SizedBox(height: 16),
      photo('hallway', width: double.infinity),
      const SizedBox(height: 22),
      Text(t == null ? 'No token yet' : t.service.token(t.number),
          style: ts(29, FontWeight.w800, t == null ? white : blue)),
      const SizedBox(height: 6),
      Text(
          t == null
              ? 'Join a queue from Home and your token, place and wait time show up here.'
              : '${t.service.name}\nPlace ${ahead + 1} in line · about ${t.service.waitFor(ahead)} min',
          style: ts(16, FontWeight.w400, muted)),
      const SizedBox(height: 28),
      FilledButton(
          onPressed: t == null ? onBrowse : store.leave,
          child: Text(t == null ? 'Browse services' : 'Leave queue')),
    ]);
  }
}
