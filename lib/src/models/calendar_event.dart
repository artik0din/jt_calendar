import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents a single calendar event that can be displayed as a marker/dot.
///
/// Each event has an optional [color] for its dot indicator and an optional
/// [label] for accessibility or tooltip purposes.
///
/// ```dart
/// final event = CalendarEvent(
///   color: Colors.red,
///   label: 'Meeting',
/// );
/// ```
class CalendarEvent extends Equatable {
  /// Creates a calendar event.
  ///
  /// The [color] defaults to the theme's primary color when displayed.
  /// The [label] is optional and used for accessibility.
  const CalendarEvent({
    this.color,
    this.label,
  });

  /// The color of the event dot indicator.
  ///
  /// If null, the theme's [CalendarTheme.dotColor] is used.
  final Color? color;

  /// An optional label for this event.
  ///
  /// Used for accessibility and potential tooltip display.
  final String? label;

  @override
  List<Object?> get props => [color, label];
}
