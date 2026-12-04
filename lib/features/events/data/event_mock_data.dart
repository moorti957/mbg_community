import '../models/event_model.dart';

class EventMockData {
  EventMockData._();

  static final _av1 =
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&q=80';
  static final _av2 =
      'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&q=80';
  static final _av3 =
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80';
  static final _av4 =
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&q=80';
  static final _av5 =
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80';
  static final _av6 =
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100&q=80';

  static List<EventModel> upcoming = [
    EventModel(
      id: 'e1',
      title: 'Managing Anxiety in Clinical Practice',
      description:
          'Evidence-based strategies, practical tools, and real-world insights for supporting clients with anxiety.',
      category: 'Webinar',
      imageUrl:
          'https://images.unsplash.com/photo-1591115765373-5207764f72e7?w=800&q=80',
      dateLabel: 'Nov 05, 2026',
      timeLabel: '11:00 AM – 12:30 PM (EST)',
      location: 'Online Event',
      attendeeCountLabel: '120+ attending',
      attendeeAvatarUrls: [_av1, _av2, _av3],
      format: EventFormat.online,
      isRegistered: false,
      meetingUrl: 'https://zoom.us/j/999999999',
      platformDetail: 'Live on Zoom',
      longDescription:
          "Anxiety is one of the most common presenting concerns in behavioral health settings. In this webinar, we'll explore evidence-based approaches, practical interventions, and real-world strategies to effectively support clients across different age groups and settings.",
      costLabel: 'Free for community members',
      certificateLabel: 'Certificate of completion provided',
      learningObjectives: [
        'Understand current evidence-based approaches for anxiety treatment.',
        'Explore practical tools and interventions for diverse populations.',
        'Learn strategies for integrating anxiety-focused work into clinical practice.',
        'Engage in a live Q&A with experienced clinicians.',
      ],
      speakers: [
        EventSpeaker(
          name: 'Dr. Amara Okafor',
          role: 'Clinical Psychologist',
          bio:
              'Dr. Okafor has over 15 years of experience treating anxiety disorders across community mental health settings.',
          imageUrl:
              'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=200&q=80',
        ),
        EventSpeaker(
          name: 'Michael Chen, LCSW',
          role: 'Senior Clinical Supervisor',
          bio:
              'Michael specializes in training clinicians on practical, evidence-based interventions for anxiety.',
          imageUrl:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
        ),
      ],
      agenda: [
        EventAgendaItem(
          time: '11:00 AM',
          title: 'Welcome & Introduction',
          description: 'Framing the anxiety landscape.',
        ),
        EventAgendaItem(
          time: '11:15 AM',
          title: 'Evidence-Based Approaches',
          description: 'CBT, ACT, and mindfulness-based techniques.',
        ),
        EventAgendaItem(
          time: '11:45 AM',
          title: 'Practical Tools & Interventions',
          description: 'Case-based demonstration.',
        ),
        EventAgendaItem(
          time: '12:15 PM',
          title: 'Live Q&A',
          description: 'Open discussion with clinicians.',
        ),
      ],
      resources: [
        EventResource(
          title: 'Anxiety Treatment Toolkit (PDF)',
          description: 'Practical tools you can use right away.',
        ),
        EventResource(
          title: 'Evidence-Based Intervention Summary',
          description: 'Quick reference of interventions.',
        ),
      ],
      faqs: [
        EventFaq(
          question: 'Will this session be recorded?',
          answer:
              'Yes — all registrants will receive access to the recording within 48 hours of the live session.',
        ),
        EventFaq(
          question: 'Is a certificate provided?',
          answer:
              'Yes, a certificate of completion is provided to all attendees who stay for the full session.',
        ),
        EventFaq(
          question: 'Can I ask questions during the webinar?',
          answer:
              'Absolutely — the last 15 minutes are dedicated to a live Q&A.',
        ),
      ],
    ),
    EventModel(
      id: 'e2',
      title: 'Supervision & Coaching Best Practices',
      description:
          'Tools and approaches for effective clinical supervision and team growth.',
      category: 'Workshop',
      imageUrl:
          'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=800&q=80',
      dateLabel: 'Nov 07, 2026',
      timeLabel: '10:00 AM – 4:00 PM (EST)',
      location: 'Boston, MA, USA',
      attendeeCountLabel: '85+ attending',
      attendeeAvatarUrls: [_av2, _av4, _av5],
      format: EventFormat.inPerson,
      isRegistered: true,
    ),
    EventModel(
      id: 'e3',
      title: 'Peer Consultation Roundtable',
      description:
          'Share experiences, discuss challenges and build your professional network.',
      category: 'Networking',
      imageUrl:
          'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800&q=80',
      dateLabel: 'Nov 06, 2026',
      timeLabel: '12:00 PM – 1:30 PM (EST)',
      location: 'Online Event',
      attendeeCountLabel: '65+ attending',
      attendeeAvatarUrls: [_av3, _av6, _av1],
      format: EventFormat.online,
      isWaitlisted: true,
    ),
    EventModel(
      id: 'e4',
      title: 'Behavioral Health Innovations Summit 2025',
      description:
          'Inspiring ideas, real-world solutions and a stronger tomorrow.',
      category: 'Conference',
      imageUrl:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800&q=80',
      dateLabel: 'Nov 05-08, 2026',
      timeLabel: '9:00 AM – 5:00 PM (EST)',
      location: 'Chicago, IL, USA',
      attendeeCountLabel: '300+ attending',
      attendeeAvatarUrls: [_av4, _av5, _av6],
      format: EventFormat.inPerson,
      isRegistered: true,
    ),
  ];

  static List<EventModel> past = [
    EventModel(
      id: 'p1',
      title: 'Cultural Responsiveness in Community Mental Health',
      description:
          'Practical strategies for culturally responsive outreach and care.',
      category: 'Webinar',
      imageUrl:
          'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=800&q=80',
      dateLabel: 'Oct 03, 2026',
      timeLabel: '1:00 PM – 2:30 PM (EST)',
      location: 'Online Event',
      attendeeCountLabel: '255 attending',
      attendeeAvatarUrls: [_av1, _av3, _av5],
      status: EventStatus.past,
      format: EventFormat.online,
      isRegistered: true,
      recordingDuration: '1:28:45',
      recordingUrl: 'https://example.com/recording/p1',
    ),
    EventModel(
      id: 'p2',
      title: 'Building Effective Supervision Relationships',
      description:
          'Best practices for building trust and clarity in clinical supervision.',
      category: 'Workshop',
      imageUrl:
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=800&q=80',
      dateLabel: 'Oct 01, 2026',
      timeLabel: '10:00 AM – 12:00 PM (EST)',
      location: 'Boston, MA, USA',
      attendeeCountLabel: '189 attending',
      attendeeAvatarUrls: [_av2, _av4, _av6],
      status: EventStatus.past,
      format: EventFormat.inPerson,
      isRegistered: true,
      recordingDuration: '1:15:30',
      recordingUrl: 'https://example.com/recording/p2',
    ),
    EventModel(
      id: 'p3',
      title: 'Community Mental Health Peer Roundtable',
      description:
          'Peer professionals sharing challenges and solutions from the field.',
      category: 'Networking',
      imageUrl:
          'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800&q=80',
      dateLabel: 'Oct 10, 2026',
      timeLabel: '3:00 PM – 4:30 PM (EST)',
      location: 'Online Event',
      attendeeCountLabel: '140 attending',
      attendeeAvatarUrls: [_av3, _av1, _av4],
      status: EventStatus.past,
      format: EventFormat.online,
      isRegistered: true,
      recordingDuration: '1:05:12',
      recordingUrl: 'https://example.com/recording/p3',
    ),
    EventModel(
      id: 'p4',
      title: 'Advancing Equity in Behavioral Health Services',
      description: 'A roadmap for equitable care across diverse communities.',
      category: 'Conference',
      imageUrl:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800&q=80',
      dateLabel: 'Oct 07, 2026',
      timeLabel: '9:00 AM – 5:00 PM (EST)',
      location: 'Chicago, IL, USA',
      attendeeCountLabel: '320 attending',
      attendeeAvatarUrls: [_av4, _av5, _av6],
      status: EventStatus.past,
      format: EventFormat.inPerson,
      isRegistered: true,
      recordingDuration: '1:42:10',
      recordingUrl: 'https://example.com/recording/p4',
    ),
  ];
}
