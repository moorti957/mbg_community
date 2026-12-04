// lib/features/field_notes/models/field_resource.dart
//
// Reusable resource model for Field Notes, the detail screen and
// My Saved Resources. Replaces the private `_Note` class.

import 'package:flutter/foundation.dart';

/// One titled block of body copy on the detail screen.
@immutable
class ResourceSection {
  const ResourceSection({required this.heading, required this.body});

  final String heading;
  final String body;

  Map<String, dynamic> toJson() => {'heading': heading, 'body': body};

  factory ResourceSection.fromJson(Map<String, dynamic> json) =>
      ResourceSection(
        heading: (json['heading'] as String?) ?? '',
        body: (json['body'] as String?) ?? '',
      );
}

@immutable
class FieldResource {
  const FieldResource({
    required this.id,
    required this.imagePath,
    required this.category,
    required this.title,
    required this.description,
    required this.readMinutes,
    required this.publishedOn,
    this.sections = const [],
  });

  /// Stable unique id — used as the storage key, never change it once shipped.
  final String id;
  final String imagePath;
  final String category;
  final String title;
  final String description;
  final int readMinutes;
  final DateTime publishedOn;
  final List<ResourceSection> sections;

  String get readingTime => '$readMinutes min read';

  static final _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// e.g. "Nov 7, 2026" — no intl package needed.
  String get publishedLabel =>
      '${_months[publishedOn.month - 1]} ${publishedOn.day}, ${publishedOn.year}';

  /// Case-insensitive match on title and category.
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.toLowerCase().contains(q) ||
        category.toLowerCase().contains(q);
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'imagePath': imagePath,
    'category': category,
    'title': title,
    'description': description,
    'readMinutes': readMinutes,
    'publishedOn': publishedOn.toIso8601String(),
    'sections': sections.map((s) => s.toJson()).toList(),
  };

  factory FieldResource.fromJson(Map<String, dynamic> json) => FieldResource(
    id: json['id'] as String,
    imagePath: (json['imagePath'] as String?) ?? '',
    category: (json['category'] as String?) ?? '',
    title: (json['title'] as String?) ?? '',
    description: (json['description'] as String?) ?? '',
    readMinutes: (json['readMinutes'] as num?)?.toInt() ?? 0,
    publishedOn:
        DateTime.tryParse(json['publishedOn'] as String? ?? '') ??
        DateTime(2026),
    sections: ((json['sections'] as List?) ?? [])
        .whereType<Map>()
        .map((m) => ResourceSection.fromJson(Map<String, dynamic>.from(m)))
        .toList(),
  );

  @override
  bool operator ==(Object other) => other is FieldResource && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// The Field Notes catalogue. FieldNotesScreen renders this list, and saved
/// items are refreshed from it on load so content edits show up everywhere.
///
/// Image paths, tags, card copy and read times match the former `_notes`.
class FieldResources {
  FieldResources._();

  static final List<FieldResource> all = [
    FieldResource(
      id: 'harm-reduction-everyday-practice',
      imagePath: 'assets/images/training.jpg',
      category: 'Substance Use',
      title: 'Harm Reduction in Everyday Practice',
      description:
          'Promoting safe use and building client trust.',
      readMinutes: 6,
      publishedOn: DateTime(2026, 11, 7),
      sections: [
        ResourceSection(
          heading: 'Why it matters',
          body:
              'Harm reduction accepts that change happens in steps. Instead of '
              'requiring abstinence first, it focuses on keeping clients safer '
              'today while building the trust needed for bigger changes later.',
        ),
        ResourceSection(
          heading: 'In practice',
          body:
              'Ask what the client already does to stay safe, offer concrete '
              'options such as safer-use supplies or check-in plans, and agree '
              'on one realistic next step. Avoid labels and moralising language.',
        ),
        ResourceSection(
          heading: 'Key takeaway',
          body:
              'Every reduction in risk counts. Respect, consistency and '
              'practical support keep clients engaged with care.',
        ),
      ],
    ),
    FieldResource(
      id: 'building-trust-through-conversation',
      imagePath: 'assets/images/fn_trust.png',
      category: 'Client Engagement',
      title: 'Building Trust Through Talk',
      description: 'Simple ways to build trust through good.',
      readMinutes: 5,
      publishedOn: DateTime(2026, 9, 22),
      sections: [
        ResourceSection(
          heading: 'Start with curiosity',
          body:
              'Open-ended questions ("What has this week been like?") invite '
              'clients to share on their terms and signal that their '
              'perspective matters.',
        ),
        ResourceSection(
          heading: 'Reflect, don\'t fix',
          body:
              'Summarise what you heard before offering advice. Reflective '
              'listening shows understanding and often helps clients find '
              'their own solutions.',
        ),
        ResourceSection(
          heading: 'Be consistent',
          body:
              'Follow through on small promises — calling back when you said '
              'you would builds more trust than any single conversation.',
        ),
      ],
    ),
    FieldResource(
      id: 'de-escalation-skills-that-work',
      imagePath: 'assets/images/fn_deescalation.png',
      category: 'Crisis Response',
      title: 'De-escalation Skills That Work',
      description: 'Ways to reduce risks and keep clients safe.',
      readMinutes: 7,
      publishedOn: DateTime(2026, 9, 8),
      sections: [
        ResourceSection(
          heading: 'Regulate yourself first',
          body:
              'Slow your breathing, lower your voice and keep an open posture. '
              'Clients mirror the energy in the room.',
        ),
        ResourceSection(
          heading: 'Validate and offer choices',
          body:
              'Name the feeling ("You sound really frustrated") and offer two '
              'simple options. Choice restores a sense of control.',
        ),
        ResourceSection(
          heading: 'Know your exit',
          body:
              'Keep a clear path to the door, know your team\'s safety plan '
              'and step away when the situation needs more support.',
        ),
      ],
    ),
    FieldResource(
      id: 'clear-effective-progress-notes',
      imagePath: 'assets/images/fn_notes.png',
      category: 'Documentation',
      title: 'Clear and Effective Progress Notes',
      description:
          'Tips for clear, concise, person-centered notes.',
      readMinutes: 4,
      publishedOn: DateTime(2026, 8, 25),
      sections: [
        ResourceSection(
          heading: 'Be objective',
          body:
              'Record what you observed and what the client said, using quotes '
              'where helpful. Keep interpretations clearly labelled.',
        ),
        ResourceSection(
          heading: 'Use a structure',
          body:
              'Formats like SOAP or DAP keep notes consistent: what happened, '
              'your assessment, and the plan for follow-up.',
        ),
        ResourceSection(
          heading: 'Write it promptly',
          body:
              'Complete notes the same day while details are fresh, and link '
              'each note to the client\'s goals.',
        ),
      ],
    ),
  ];

  static FieldResource? byId(String id) {
    for (final r in all) {
      if (r.id == id) return r;
    }
    return null;
  }
}
