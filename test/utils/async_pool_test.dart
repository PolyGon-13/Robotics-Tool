import 'package:flutter_test/flutter_test.dart';
import 'package:robotics_tool/utils/async_pool.dart';

void main() {
  test('runs every item with bounded concurrency', () async {
    var running = 0, peak = 0;
    final done = <int>[];
    await forEachLimited(List.generate(50, (i) => i), 6, (i) async {
      running++;
      if (running > peak) peak = running;
      await Future<void>.delayed(const Duration(milliseconds: 1));
      done.add(i);
      running--;
    });
    expect(done.toSet().length, 50);
    expect(peak, 6);
  });
}
