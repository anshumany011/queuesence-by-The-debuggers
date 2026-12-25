import 'package:flutter/material.dart';
import '../data/store.dart';
import '../theme.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  int selected = 0;

  Widget stat(IconData icon, String value, String label) => Expanded(
        child: Container(
          height: 134,
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(18)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: blue, size: 21),
            const SizedBox(height: 8),
            FittedBox(child: Text(value, style: ts(26, FontWeight.w800))),
            Text(label, maxLines: 2, style: ts(13, FontWeight.w600, muted)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final s = store.services[selected];
          return Scaffold(
            body: CustomScrollView(slivers: [
              SliverAppBar.medium(
                backgroundColor: bg,
                leading: const CloseButton(),
                title: Text('Admin console', style: ts(22, FontWeight.w800)),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList.list(children: [
                  Row(children: [
                    stat(Icons.group_outlined, '${store.totalWaiting}', 'Students waiting'),
                    const SizedBox(width: 10),
                    stat(Icons.grid_view_rounded, '${store.activeCounters}', 'Active counters'),
                    const SizedBox(width: 10),
                    stat(Icons.schedule, '${store.averageWait} min', 'Average wait'),
                  ]),
                  const SizedBox(height: 24),
                  segmented([for (final x in store.services) x.code], selected,
                      (i) => setState(() => selected = i)),
                  const SizedBox(height: 20),
                  Text(s.name, style: ts(18, bold)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.fromLTRB(19, 18, 8, 14),
                    decoration: BoxDecoration(
                        border: Border.all(color: line), borderRadius: BorderRadius.circular(18)),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Current token', style: ts(13, FontWeight.w600, muted)),
                          FittedBox(
                              child: Text(s.token(s.current), style: ts(42, FontWeight.w800, blue))),
                        ]),
                      ),
                      Column(children: [
                        Text('Counters', style: ts(13, FontWeight.w600, muted)),
                        Row(children: [
                          IconButton(
                              onPressed: () => store.changeCounters(s, -1),
                              icon: const Icon(Icons.remove)),
                          Text('${s.open}/${s.total}', style: ts(18, bold)),
                          IconButton(
                              onPressed: () => store.changeCounters(s, 1),
                              icon: const Icon(Icons.add)),
                        ]),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 22),
                  Text('Waiting (${s.waiting.length})', style: ts(18, bold)),
                  for (var i = 0; i < s.waiting.length; i++)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration:
                          const BoxDecoration(border: Border(bottom: BorderSide(color: line))),
                      child: Row(children: [
                        SizedBox(
                            width: 84,
                            child: Text(s.token(s.current + i + 1),
                                style: ts(17, bold, i == 0 ? blue : white))),
                        Expanded(child: Text(s.waiting[i], style: ts(16))),
                        Text(i == 0 ? 'Next' : '~${s.waitFor(i)} min',
                            style: ts(13, FontWeight.w600, muted)),
                      ]),
                    ),
                ]),
              ),
            ]),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: FilledButton.icon(
                  onPressed: s.waiting.isEmpty ? null : () => store.callNext(s),
                  icon: const Icon(Icons.notifications_active_outlined),
                  label: const Text('Call next'),
                ),
              ),
            ),
          );
        },
      );
}
