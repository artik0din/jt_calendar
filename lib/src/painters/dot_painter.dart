import 'package:flutter/material.dart';

import '../models/calendar_event.dart';
import '../theme/calendar_theme.dart';

/// A widget that paints event dot indicators below a day cell.
///
/// Displays up to [maxDots] colored circles based on the provided [events].
/// Dot colors fall back to [CalendarTheme.dotColor] when the event's color
/// is null.
class DotIndicator extends StatelessWidget {
  /// Creates a dot indicator for the given [events].
  const DotIndicator({
    required this.events,
    required this.theme,
    super.key,
    this.maxDots = 3,
  });

  /// The events to display dots for.
  final List<CalendarEvent> events;

  /// The calendar theme for default dot styling.
  final CalendarTheme theme;

  /// Maximum number of dots to display.
  final int maxDots;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const SizedBox.shrink();
    }

    final int count = events.length > maxDots ? maxDots : events.length;
    final Color fallback = theme.dotColor ?? Colors.blue;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(count, (int i) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 1.0),
          width: theme.dotSize,
          height: theme.dotSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: events[i].color ?? fallback,
          ),
        );
      }),
    );
  }
}
