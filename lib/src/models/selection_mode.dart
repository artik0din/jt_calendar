/// The date selection behaviour for the calendar.
///
/// Determines how many dates the user can select and whether
/// range selection is enabled.
enum SelectionMode {
  /// Only a single date can be selected at a time.
  single,

  /// Multiple individual dates can be selected.
  multiple,

  /// A contiguous range of dates can be selected by tapping start and end.
  range,
}
