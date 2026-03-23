import 'package:flutter_test/flutter_test.dart';
import 'package:jt_calendar/jt_calendar.dart';

void main() {
  group('JTDateUtils', () {
    test('normalizeDate strips time', () {
      final DateTime date = DateTime(2024, 3, 15, 14, 30, 45);
      final DateTime normalized = JTDateUtils.normalizeDate(date);
      expect(normalized, DateTime(2024, 3, 15));
      expect(normalized.hour, 0);
      expect(normalized.minute, 0);
    });

    test('isSameDay returns true for same day', () {
      expect(
        JTDateUtils.isSameDay(
          DateTime(2024, 3, 15, 10),
          DateTime(2024, 3, 15, 20),
        ),
        isTrue,
      );
    });

    test('isSameDay returns false for different days', () {
      expect(
        JTDateUtils.isSameDay(DateTime(2024, 3, 15), DateTime(2024, 3, 16)),
        isFalse,
      );
    });

    test('isSameMonth works correctly', () {
      expect(
        JTDateUtils.isSameMonth(DateTime(2024, 3, 1), DateTime(2024, 3, 31)),
        isTrue,
      );
      expect(
        JTDateUtils.isSameMonth(DateTime(2024, 3, 1), DateTime(2024, 4, 1)),
        isFalse,
      );
    });

    test('daysInMonth returns correct count', () {
      expect(JTDateUtils.daysInMonth(2024, 2), 29); // Leap year
      expect(JTDateUtils.daysInMonth(2023, 2), 28);
      expect(JTDateUtils.daysInMonth(2024, 1), 31);
      expect(JTDateUtils.daysInMonth(2024, 4), 30);
    });

    test('firstDayOfMonth returns first day', () {
      expect(
        JTDateUtils.firstDayOfMonth(DateTime(2024, 3, 15)),
        DateTime(2024, 3, 1),
      );
    });

    test('lastDayOfMonth returns last day', () {
      expect(
        JTDateUtils.lastDayOfMonth(DateTime(2024, 2, 15)),
        DateTime(2024, 2, 29),
      );
    });

    test('firstDayOfWeek returns Monday by default', () {
      // March 15, 2024 is a Friday
      final DateTime result = JTDateUtils.firstDayOfWeek(DateTime(2024, 3, 15));
      expect(result.weekday, DateTime.monday);
      expect(result, DateTime(2024, 3, 11));
    });

    test('firstDayOfWeek respects startOfWeek', () {
      // March 15, 2024 is a Friday, Sunday start
      final DateTime result = JTDateUtils.firstDayOfWeek(
        DateTime(2024, 3, 15),
        startOfWeek: 7,
      );
      expect(result.weekday, DateTime.sunday);
      expect(result, DateTime(2024, 3, 10));
    });

    test('weekDates returns 7 dates', () {
      final List<DateTime> dates = JTDateUtils.weekDates(DateTime(2024, 3, 15));
      expect(dates.length, 7);
      expect(dates.first.weekday, DateTime.monday);
    });

    test('monthGridDates returns complete weeks', () {
      final List<DateTime> dates = JTDateUtils.monthGridDates(2024, 3);
      expect(dates.length % 7, 0);
      expect(dates.first.weekday, DateTime.monday);
    });

    test('monthsBetween returns correct months', () {
      final List<DateTime> months = JTDateUtils.monthsBetween(
        DateTime(2024, 1, 1),
        DateTime(2024, 6, 30),
      );
      expect(months.length, 6);
      expect(months.first, DateTime(2024, 1));
      expect(months.last, DateTime(2024, 6));
    });

    test('weeksBetween returns week starts', () {
      final List<DateTime> weeks = JTDateUtils.weeksBetween(
        DateTime(2024, 3, 1),
        DateTime(2024, 3, 31),
      );
      expect(weeks.isNotEmpty, isTrue);
      for (final DateTime w in weeks) {
        expect(w.weekday, DateTime.monday);
      }
    });
  });
}
