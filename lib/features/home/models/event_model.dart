class EventModel {
  final String id;
  final String title;
  final String description;
  final String dateLabel; // "JUN 24, 2025"
  final String timeLabel; // "10:00 AM – 12:00 PM (EST)"
  final String thumbnailUrl;
  final String eventType; // "Online Event"
  final bool isOnline;
  final DateTime? startDate;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dateLabel,
    required this.timeLabel,
    required this.thumbnailUrl,
    this.eventType = 'Online Event',
    this.isOnline = true,
    this.startDate,
  });

  // 🔌 INTEGRATE: If you already have an Event model in your project,
  // DELETE this class and use yours. This is only for the reference UI.
}
