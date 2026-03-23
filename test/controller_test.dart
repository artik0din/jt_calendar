import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jt_calendar/jt_calendar.dart';

void main() {
  group('CalendarController', () {
    late CalendarController controller;

    setUp(() {
      controller = CalendarController(
        initialDate: DateTime(2024, 3, 15),
      );
    });

    tearDown(() {
      controller.dispose();
    });

    test('initial state is correct', () {
      expect(controller.focusedDate, DateTime(2024, 3, 15));
      expect(controller.calendarMode, CalendarMode.month);
      expect(controller.selectionMode, SelectionMode.single);
      expect(controller.selectedDates, isEmpty);
      expect(controller.selectedRange, isNull);
    });

    test('goToDate updates focused date', () {
      controller.goToDate(DateTime(2024, 6, 1));
      expect(controller.focusedDate, DateTime(2024, 6, 1));
    });

    test('goToNext moves to next month in month mode', () {
      controller.goToNext();
      expect(controller.focusedDate.month, 4);
      expect(controller.focusedDate.year, 2024);
    });

    test('goToPrevious moves to previous month', () {
      controller.goToPrevious();
      expect(controller.focusedDate.month, 2);
    });

    test('goToNext moves by week in week mode', () {
      controller.setCalendarMode(CalendarMode.week);
      final DateTime before = controller.focusedDate;
      controller.goToNext();
      expect(
        controller.focusedDate.difference(before).inDays,
        7,
      );
    });

    test('toggleMode switches between month and week', () {
      expect(controller.calendarMode, CalendarMode.month);
      controller.toggleMode();
      expect(controller.calendarMode, CalendarMode.week);
      controller.toggleMode();
      expect(controller.calendarMode, CalendarMode.month);
    });

    test('single selection selects one date', () {
      controller.selectDate(DateTime(2024, 3, 10));
      expect(controller.selectedDates, {DateTime(2024, 3, 10)});

      controller.selectDate(DateTime(2024, 3, 20));
      expect(controller.selectedDates, {DateTime(2024, 3, 20)});
    });

    test('multiple selection toggles dates', () {
      controller.setSelectionMode(SelectionMode.multiple);
      controller.selectDate(DateTime(2024, 3, 10));
      controller.selectDate(DateTime(2024, 3, 20));
      expect(controller.selectedDates.length, 2);

      controller.selectDate(DateTime(2024, 3, 10));
      expect(controller.selectedDates.length, 1);
    });

    test('range selection creates range', () {
      controller.setSelectionMode(SelectionMode.range);
      controller.selectDate(DateTime(2024, 3, 10));
      expect(controller.selectedRange, isNull);

      controller.selectDate(DateTime(2024, 3, 15));
      expect(controller.selectedRange, isNotNull);
      expect(controller.selectedRange!.start, DateTime(2024, 3, 10));
      expect(controller.selectedRange!.end, DateTime(2024, 3, 15));
      expect(controller.selectedDates.length, 6);
    });

    test('range selection works in reverse order', () {
      controller.setSelectionMode(SelectionMode.range);
      controller.selectDate(DateTime(2024, 3, 20));
      controller.selectDate(DateTime(2024, 3, 10));
      expect(controller.selectedRange!.start, DateTime(2024, 3, 10));
      expect(controller.selectedRange!.end, DateTime(2024, 3, 20));
    });

    test('clearSelection clears everything', () {
      controller.selectDate(DateTime(2024, 3, 10));
      controller.clearSelection();
      expect(controller.selectedDates, isEmpty);
      expect(controller.selectedRange, isNull);
    });

    test('isSelected works', () {
      controller.selectDate(DateTime(2024, 3, 10));
      expect(controller.isSelected(DateTime(2024, 3, 10)), isTrue);
      expect(controller.isSelected(DateTime(2024, 3, 11)), isFalse);
    });

    test('events management works', () {
      controller.setEvents({
        DateTime(2024, 3, 15): [
          const CalendarEvent(color: Colors.red),
        ],
      });
      expect(controller.eventsFor(DateTime(2024, 3, 15)).length, 1);
      expect(controller.eventsFor(DateTime(2024, 3, 16)), isEmpty);
    });

    test('addEvents appends to existing', () {
      controller.setEvents({
        DateTime(2024, 3, 15): [
          const CalendarEvent(color: Colors.red),
        ],
      });
      controller.addEvents(DateTime(2024, 3, 15), [
        const CalendarEvent(color: Colors.blue),
      ]);
      expect(controller.eventsFor(DateTime(2024, 3, 15)).length, 2);
    });

    test('notifies listeners', () {
      int count = 0;
      controller.addListener(() => count++);
      controller.goToDate(DateTime(2024, 6, 1));
      controller.selectDate(DateTime(2024, 3, 10));
      controller.toggleMode();
      expect(count, 3);
    });
  });
}
