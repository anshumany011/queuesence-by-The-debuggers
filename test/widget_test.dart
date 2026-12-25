import 'package:flutter_test/flutter_test.dart';
import 'package:queuesense/data/store.dart';

void main() {
  test('dummy data matches the dashboard, and call next updates it', () {
    final store = Store();
    expect(store.totalWaiting, 11);
    expect(store.activeCounters, 6);
    expect(store.averageWait, 10);
    store.callNext(store.services.first);
    expect(store.totalWaiting, 10);
    expect(store.averageWait, 9);
  });
}
