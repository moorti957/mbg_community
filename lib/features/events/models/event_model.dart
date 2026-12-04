class EventModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;
  final String dateLabel;
  final String timeLabel;
  final String location;
  final String attendeeCountLabel;
  final List<String> attendeeAvatarUrls;
  final bool isBookmarked;
  final bool isRegistered;
  final bool isWaitlisted;
  final String? meetingUrl;
  final String? recordingUrl;
  final String? recordingDuration;
  final EventStatus status;
  final EventFormat format;

  // ----- Detail-only fields (used by EventDetailsScreen) -----
  final String? longDescription;
  final List<String> learningObjectives;
  final List<EventSpeaker> speakers;
  final List<EventAgendaItem> agenda;
  final List<EventResource> resources;
  final List<EventFaq> faqs;
  final String? costLabel;
  final String? certificateLabel;
  final String? platformDetail;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.dateLabel,
    required this.timeLabel,
    required this.location,
    required this.attendeeCountLabel,
    required this.attendeeAvatarUrls,
    this.isBookmarked = false,
    this.isRegistered = false,
    this.isWaitlisted = false,
    this.meetingUrl,
    this.recordingUrl,
    this.recordingDuration,
    this.status = EventStatus.upcoming,
    this.format = EventFormat.online,
    this.longDescription,
    this.learningObjectives = const [],
    this.speakers = const [],
    this.agenda = const [],
    this.resources = const [],
    this.faqs = const [],
    this.costLabel,
    this.certificateLabel,
    this.platformDetail,
  });

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? imageUrl,
    String? dateLabel,
    String? timeLabel,
    String? location,
    String? attendeeCountLabel,
    List<String>? attendeeAvatarUrls,
    bool? isBookmarked,
    bool? isRegistered,
    bool? isWaitlisted,
    String? meetingUrl,
    String? recordingUrl,
    String? recordingDuration,
    EventStatus? status,
    EventFormat? format,
    String? longDescription,
    List<String>? learningObjectives,
    List<EventSpeaker>? speakers,
    List<EventAgendaItem>? agenda,
    List<EventResource>? resources,
    List<EventFaq>? faqs,
    String? costLabel,
    String? certificateLabel,
    String? platformDetail,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      dateLabel: dateLabel ?? this.dateLabel,
      timeLabel: timeLabel ?? this.timeLabel,
      location: location ?? this.location,
      attendeeCountLabel: attendeeCountLabel ?? this.attendeeCountLabel,
      attendeeAvatarUrls: attendeeAvatarUrls ?? this.attendeeAvatarUrls,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isRegistered: isRegistered ?? this.isRegistered,
      isWaitlisted: isWaitlisted ?? this.isWaitlisted,
      meetingUrl: meetingUrl ?? this.meetingUrl,
      recordingUrl: recordingUrl ?? this.recordingUrl,
      recordingDuration: recordingDuration ?? this.recordingDuration,
      status: status ?? this.status,
      format: format ?? this.format,
      longDescription: longDescription ?? this.longDescription,
      learningObjectives: learningObjectives ?? this.learningObjectives,
      speakers: speakers ?? this.speakers,
      agenda: agenda ?? this.agenda,
      resources: resources ?? this.resources,
      faqs: faqs ?? this.faqs,
      costLabel: costLabel ?? this.costLabel,
      certificateLabel: certificateLabel ?? this.certificateLabel,
      platformDetail: platformDetail ?? this.platformDetail,
    );
  }
}

// =====================================================
// Nested models for Event Details
// =====================================================
class EventSpeaker {
  final String name;
  final String role;
  final String? bio;
  final String? imageUrl;

  EventSpeaker({
    required this.name,
    required this.role,
    this.bio,
    this.imageUrl,
  });
}

class EventAgendaItem {
  final String time;
  final String title;
  final String? description;

  EventAgendaItem({required this.time, required this.title, this.description});
}

class EventResource {
  final String title;
  final String? description;
  final String? url;

  EventResource({required this.title, this.description, this.url});
}

class EventFaq {
  final String question;
  final String answer;

  EventFaq({required this.question, required this.answer});
}

enum EventStatus { upcoming, past }

enum EventFormat { online, inPerson }
