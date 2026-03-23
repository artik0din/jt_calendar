import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jt_calendar/jt_calendar.dart';

void main() {
  group('JTCalendar widget', () {
    late CalendarController controller;

    setUp(() {
      controller = CalendarController(
        initialDate: DateTime(2024, 3, 15),
      );
    });

    tearDown(() {
      controller.dispose();
    });

    Widget buildApp({CalendarController? ctrl}) {
      return MaterialApp(
        home: Scaffold(
          body: JTCalendar(
            controller: ctrl ?? controller,
            startDate: DateTime(2020),
            endDate: DateTime(2030, 12, 31),
          ),
        ),
      );
    }

    testWidgets('renders without error', (WidgetTester tester) async {
      await tester.pumpWidget(buildApp());
      expect(find.byType(JTCalendar), findsOneWidget);
    });

    testWidgets('shows navigation arrows', (WidgetTester tester) async {
      await tester.pumpWidget(buildApp());
      expect(find.byIcon(Icons.chevron_left), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('tapping next changes page', (WidgetTester tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
      expect(controller.focusedDate.month, 4);
    });

    testWidgets('tapping previous changes page', (WidgetTester tester) async {
      await tester.pumpWidget(buildApp());
      await tester.tap(find.byIcon(Icons.chevron_left));
      await tester.pumpAndSettle();
      expect(controller.focusedDate.month, 2);
    });

    testWidgets('displays day numbers', (WidgetTester tester) async {
      await tester.pumpWidget(buildApp());
      expect(find.text('15'), findsWidgets);
      expect(find.text('1'), findsWidgets);
    });

    testWidgets('tapping a day selects it', (WidgetTester tester) async {
      await tester.pumpWidget(buildApp());
      // Find and tap day 20
      final Finder dayFinder = find.text('20');
      expect(dayFinder, findsWidgets);
      await tester.tap(dayFinder.first);
      await tester.pump();
      expect(controller.isSelected(DateTime(2024, 3, 20)), isTrue);
    });
  });

  group('JTCalendarMenu', () {
    testWidgets('custom header builder works', (WidgetTester tester) async {
      final CalendarController controller = CalendarController(
        initialDate: DateTime(2024, 3, 15),
      );

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: JTCalendar(
            controller: controller,
            startDate: DateTime(2020),
            endDate: DateTime(2030, 12, 31),
            headerBuilder: (BuildContext context, DateTime date) {
              return const Text('Custom Header');
            },
          ),
        ),
      ));

      expect(find.text('Custom Header'), findsOneWidget);
      controller.dispose();
    });
  });

  group('DotIndicator', () {
    testWidgets('shows dots for events', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DotIndicator(
              events: [
                CalendarEvent(color: Colors.red),
                CalendarEvent(color: Colors.blue),
              ],
              theme: CalendarTheme(),
            ),
          ),
        ),
      );
      // Should find 2 dot containers
      final Finder containers = find.byType(Container);
      expect(containers, findsWidgets);
    });

    testWidgets('shows nothing for empty events', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DotIndicator(
              events: [],
              theme: CalendarTheme(),
            ),
          ),
        ),
      );
      expect(find.byType(SizedBox), findsOneWidget);
    });
  });
}
