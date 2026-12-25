import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView(children: [
        Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Notifications', style: ts(29, FontWeight.w800))),
        for (final n in store.notices)
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 15),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: line))),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: card,
                child: Icon(
                    n.tag == 'Status' ? Icons.confirmation_number_outlined : Icons.grid_view_rounded,
                    size: 20,
                    color: blue),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(n.title, style: ts(17, bold)),
                  const SizedBox(height: 4),
                  Text(n.body, style: ts(16, FontWeight.w400, muted)),
                  const SizedBox(height: 9),
                  chip(n.tag),
                ]),
              ),
              const SizedBox(width: 8),
              Text(n.time, style: ts(13, FontWeight.w500, muted)),
            ]),
          ),
      ]);
}
