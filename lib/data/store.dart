import 'package:flutter/foundation.dart';

class Service {
  Service(this.code, this.name, this.image, this.current, this.open, this.total, this.minutes, this.waiting);
  final String code, name, image;
  int current, open;
  final int total, minutes; // minutes = service time per student
  final List<String> waiting;

  String token(int n) => '$code-${n.toString().padLeft(3, '0')}';
  int waitFor(int ahead) => (ahead * minutes / open).round();
}

class Notice {
  Notice(this.title, this.body, this.tag, [this.time = '19 h ago']);
  final String title, body, tag, time;
}

class Ticket {
  Ticket(this.service, this.number);
  final Service service;
  final int number;
}

class Store extends ChangeNotifier {
  String name = 'Ana';
  Ticket? ticket;

  final services = [
    Service('AC', 'Accounts Department', 'accounts', 16, 2, 3, 6, ['Sneha Iyer', 'Arjun Mehta']),
    Service('AD', 'Administration Department', 'admin', 8, 1, 2, 8, ['Kavya Nair', 'Pal']),
    Service('CN', 'Canteen', 'canteen', 20, 3, 4, 3, [
      'Rahul Verma', 'Sneha Iyer', 'Kavya Nair', 'Anika Gupta', 'Arjun Mehta', 'Riya Sharma', 'Sneha Iyer'
    ]),
  ];

  final notices = [
    Notice('Administration has one counter', 'Counter 2 is closed until 2 PM. Expect a longer wait.', 'Counter'),
    Notice('Now serving AC-016', 'Accounts Department · fee receipts at counter 1.', 'Status'),
    Notice('Counter 3 opened at Canteen', 'Lunch rush: an extra counter is serving now.', 'Counter'),
  ];

  int get totalWaiting => services.fold(0, (sum, s) => sum + s.waiting.length);
  int get activeCounters => services.fold(0, (sum, s) => sum + s.open);
  int get averageWait =>
      (services.fold(0, (sum, s) => sum + s.waitFor(s.waiting.length)) / services.length).round();
  Service get shortest => services.reduce(
      (a, b) => a.waitFor(a.waiting.length) <= b.waitFor(b.waiting.length) ? a : b);

  /// Returns false if the student already holds a token.
  bool join(Service s) {
    if (ticket != null) return false;
    ticket = Ticket(s, s.current + s.waiting.length + 1);
    s.waiting.add(name);
    notifyListeners();
    return true;
  }

  void leave() {
    final t = ticket;
    if (t == null) return;
    final i = t.number - t.service.current - 1;
    if (i >= 0 && i < t.service.waiting.length) t.service.waiting.removeAt(i);
    ticket = null;
    notifyListeners();
  }

  void callNext(Service s) {
    if (s.waiting.isEmpty) return;
    s.waiting.removeAt(0);
    s.current++;
    if (ticket?.service == s && ticket!.number <= s.current) ticket = null;
    notices.insert(0, Notice('Now serving ${s.token(s.current)}', s.name, 'Status', 'Just now'));
    notifyListeners();
  }

  void changeCounters(Service s, int delta) {
    s.open = (s.open + delta).clamp(1, s.total).toInt();
    notifyListeners();
  }

  void rename(String value) {
    if (value.trim().isEmpty) return;
    final t = ticket;
    if (t != null) {
      final i = t.number - t.service.current - 1;
      if (i >= 0 && i < t.service.waiting.length) t.service.waiting[i] = value.trim();
    }
    name = value.trim();
    notifyListeners();
  }
}

final store = Store();
