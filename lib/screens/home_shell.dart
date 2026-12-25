import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';
import 'dashboard.dart';
import 'my_queue.dart';
import 'notifications.dart';
import 'profile.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;
  static const items = [
    (Icons.grid_view_rounded, 'Home'),
    (Icons.confirmation_number_outlined, 'My Queue'),
    (Icons.notifications_none, 'Notifications'),
    (Icons.person_outline, 'Profile'),
  ];

  void go(int i) => setState(() => tab = i);

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: ListenableBuilder(
            listenable: store,
            builder: (_, __) => switch (tab) {
              0 => DashboardScreen(onJoined: () => go(1)),
              1 => MyQueueScreen(onBrowse: () => go(0)),
              2 => const NotificationsScreen(),
              _ => const ProfileScreen(),
            },
          ),
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(border: Border(top: BorderSide(color: line))),
          child: SafeArea(
            child: Row(children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => go(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Icon(items[i].$1, size: 26, color: i == tab ? blue : muted),
                        Text(items[i].$2, style: ts(12, FontWeight.w600, i == tab ? blue : muted)),
                        const SizedBox(height: 3),
                        CircleAvatar(radius: 2, backgroundColor: i == tab ? blue : bg),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
        ),
      );
}
