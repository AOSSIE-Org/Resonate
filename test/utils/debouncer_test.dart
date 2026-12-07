import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/utils/debouncer.dart';

void main() {
  group('Debouncer', () {
    testWidgets('executes callback only after specified delay', (tester) async {
      var callCount = 0;
      final debouncer = Debouncer(milliseconds: 100);

      debouncer.run(() => callCount++);
      expect(callCount, 0);

      await tester.pump(const Duration(milliseconds: 99));
      expect(callCount, 0);

      await tester.pump(const Duration(milliseconds: 1));
      expect(callCount, 1);

      debouncer.dispose();
    });

    testWidgets('cancels previous callback when run is called again', (
      tester,
    ) async {
      final executedValues = <int>[];
      final debouncer = Debouncer(milliseconds: 100);

      for (var i = 0; i < 10; i++) {
        debouncer.run(() => executedValues.add(i));
        await tester.pump(const Duration(milliseconds: 20));
      }

      expect(executedValues, isEmpty);

      await tester.pump(const Duration(milliseconds: 100));
      expect(executedValues, [9]);

      debouncer.dispose();
    });

    testWidgets('dispose cancels pending callback', (tester) async {
      var callCount = 0;
      final debouncer = Debouncer(milliseconds: 100);

      debouncer.run(() => callCount++);
      await tester.pump(const Duration(milliseconds: 50));
      debouncer.dispose();

      await tester.pump(const Duration(milliseconds: 100));
      expect(callCount, 0);
    });

    testWidgets('works correctly with zero delay', (tester) async {
      var callCount = 0;
      final debouncer = Debouncer(milliseconds: 0);

      debouncer.run(() => callCount++);
      expect(callCount, 0);

      await tester.pump(Duration.zero);
      expect(callCount, 1);

      debouncer.dispose();
    });

    test('dispose can be called multiple times safely', () {
      final debouncer = Debouncer(milliseconds: 100);

      debouncer.run(() {});
      debouncer.dispose();
      expect(debouncer.dispose, returnsNormally);
    });

    testWidgets('multiple debouncer instances operate independently', (
      tester,
    ) async {
      var callCount1 = 0;
      var callCount2 = 0;

      final debouncer1 = Debouncer(milliseconds: 50);
      final debouncer2 = Debouncer(milliseconds: 100);

      debouncer1.run(() => callCount1++);
      debouncer2.run(() => callCount2++);

      await tester.pump(const Duration(milliseconds: 50));
      expect(callCount1, 1);
      expect(callCount2, 0);

      await tester.pump(const Duration(milliseconds: 50));
      expect(callCount1, 1);
      expect(callCount2, 1);

      debouncer1.dispose();
      debouncer2.dispose();
    });

    testWidgets('subsequent run after dispose schedules callback normally', (
      tester,
    ) async {
      var callCount = 0;
      final debouncer = Debouncer(milliseconds: 50);

      debouncer.run(() => callCount++);
      debouncer.dispose();

      debouncer.run(() => callCount++);
      await tester.pump(const Duration(milliseconds: 50));
      expect(callCount, 1);

      debouncer.dispose();
    });
  });
}
