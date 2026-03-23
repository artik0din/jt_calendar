import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jt_calendar/jt_calendar.dart';

void main() {
  group('CalendarEvent', () {
    test('equality works', () {
      const CalendarEvent a = CalendarEvent(color: Colors.red, label: 'Test');
      const CalendarEvent b = CalendarEvent(color: Colors.red, label: 'Test');
      const CalendarEvent c = CalendarEvent(color: Colors.blue, label: 'Test');
      expect(a, equals(b));
      expect(a, isNot(equals(c)));
    });

    test('props are correct', () {
      const CalendarEvent event = CalendarEvent(color: Colors.red, label: 'X');
      expect(event.props, [Colors.red, 'X']);
    });
  });

  group('JTDateRange', () {
    test('contains works', () {
      final JTDateRange range = JTDateRange(
        start: DateTime(2024, 3, 1),
        end: DateTime(2024, 3, 31),
      );
      expect(range.contains(DateTime(2024, 3, 15)), isTrue);
      expect(range.contains(DateTime(2024, 3, 1)), isTrue);
      expect(range.contains(DateTime(2024, 3, 31)), isTrue);
      expect(range.contains(DateTime(2024, 4, 1)), isFalse);
      expect(range.contains(DateTime(2024, 2, 28)), isFalse);
    });

    test('dayCount is correct', () {
      final JTDateRange range = JTDateRange(
        start: DateTime(2024, 3, 1),
        end: DateTime(2024, 3, 31),
      );
      expect(range.dayCount, 31);
    });

    test('equality works', () {
      final JTDateRange a = JTDateRange(
        start: DateTime(2024, 3, 1),
        end: DateTime(2024, 3, 31),
      );
      final JTDateRange b = JTDateRange(
        start: DateTime(2024, 3, 1),
        end: DateTime(2024, 3, 31),
      );
      expect(a, equals(b));
    });
  });

  group('CalendarMode', () {
    test('has month and week', () {
      expect(CalendarMode.values.length, 2);
      expect(CalendarMode.values, contains(CalendarMode.month));
      expect(CalendarMode.values, contains(CalendarMode.week));
    });
  });

  group('SelectionMode', () {
    test('has single, multiple, range', () {
      expect(SelectionMode.values.length, 3);
    });
  });
}
