// lib/features/training/data/training_program_data.dart
//
// Training Programs data. Moved unchanged from training_screen.dart.

import 'package:mbg_community/features/events/models/event_model.dart';

EventModel trainingDetailsEvent = EventModel(
  id: 'training-001',

  // Basic Information
  title: 'Managing Anxiety in Clinical Practice',
  description:
      'Evidence-based strategies, practical tools, and real-world insights for supporting clients with anxiety.',
  category: 'Webinar',

  // Banner Image
  // Banner Image
  imageUrl: 'assets/images/event_banner.jpg',

  // Date & Time
  dateLabel: 'Tuesday, June 24, 2025',
  timeLabel: '11:00 AM – 12:30 PM (EST)',

  // Event Location
  location: 'Online Event',

  // Attendees
  attendeeCountLabel: '0 attendees',
  attendeeAvatarUrls: [],

  // Event Status
  status: EventStatus.past,
  format: EventFormat.online,

  // About This Event
  longDescription:
      'Anxiety is one of the most common presenting concerns in behavioral health settings. In this webinar, we’ll explore evidence-based approaches, practical interventions, and real-world strategies to effectively support clients across different age groups and settings.',

  // Learning Objectives
  learningObjectives: [
    'Understand current evidence-based approaches for anxiety treatment',
    'Explore practical tools and interventions for diverse populations',
    'Learn strategies for integrating anxiety-focused work into clinical practice',
    'Engage in a live Q&A with experienced clinicians',
  ],

  // Event Details
  costLabel: 'Free for community members',
  certificateLabel: 'Certificate of completion provided',
  platformDetail: 'Live Online (Zoom)',
);

// ---------------------------------------------------------------------------
// Additional Training Programs
//
// Images: free stock photos from Pexels (pexels.com/license — free to use,
// no attribution required). If a URL ever fails to load, the list card shows
// its built-in fallback (mint box + graduation cap). Replace with local
// assets (assets/images/...) any time for offline use.
// ---------------------------------------------------------------------------

EventModel trainingDepressionEvent = EventModel(
  id: 'training-002',
  title: 'Managing Depression in Clinical Practice',
  description:
      'Practical, evidence-based approaches for assessing and treating depression across adult populations.',
  category: 'Webinar',
  imageUrl:
      'https://images.pexels.com/photos/7699458/pexels-photo-7699458.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, July 8, 2025',
  timeLabel: '11:00 AM – 12:30 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '64 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Depression affects how clients think, feel, and engage with treatment. This webinar reviews current screening tools, first-line psychotherapeutic approaches, and ways to sustain engagement when motivation is low, with case examples drawn from outpatient and community settings.',
  learningObjectives: [
    'Use validated screening tools such as the PHQ-9 to assess severity',
    'Apply behavioral activation and other first-line interventions',
    'Recognize when to coordinate care with prescribers and other providers',
    'Build strategies to improve client engagement and follow-through',
  ],
  costLabel: 'Free for community members',
  certificateLabel: 'Certificate of completion provided',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingTraumaInformedCareEvent = EventModel(
  id: 'training-003',
  title: 'Trauma-Informed Care and Therapy',
  description:
      'Core principles of trauma-informed care and how to embed them into everyday clinical and organizational practice.',
  category: 'Workshop',
  imageUrl:
      'https://images.pexels.com/photos/4098221/pexels-photo-4098221.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, July 22, 2025',
  timeLabel: '10:00 AM – 1:00 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '52 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Trauma-informed care shifts the question from “What is wrong with you?” to “What happened to you?”. This interactive workshop covers the six key principles of trauma-informed practice, how to avoid re-traumatization, and how teams can build safer, more collaborative environments for clients and staff.',
  learningObjectives: [
    'Describe the six key principles of a trauma-informed approach',
    'Identify practices that may unintentionally re-traumatize clients',
    'Adapt intake, documentation, and session structure to be trauma-informed',
    'Support staff wellbeing and reduce secondary traumatic stress',
  ],
  costLabel: 'Free for community members',
  certificateLabel: 'Certificate of completion provided',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingPtsdEvent = EventModel(
  id: 'training-004',
  title: 'Understanding PTSD and Trauma',
  description:
      'A clinical overview of PTSD symptoms, diagnosis, and evidence-based treatment options for trauma survivors.',
  category: 'Webinar',
  imageUrl:
      'https://images.pexels.com/photos/7468234/pexels-photo-7468234.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, August 5, 2025',
  timeLabel: '11:00 AM – 12:30 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '71 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Post-traumatic stress disorder can follow a wide range of experiences, from combat to accidents to interpersonal violence. This webinar explains how trauma affects the brain and body, walks through DSM-5 criteria, and compares leading treatments such as Prolonged Exposure, Cognitive Processing Therapy, and EMDR.',
  learningObjectives: [
    'Explain the neurobiological impact of trauma',
    'Apply DSM-5 criteria to differentiate PTSD from related conditions',
    'Compare PE, CPT, and EMDR as evidence-based treatments',
    'Plan for stabilization before trauma-focused work begins',
  ],
  costLabel: '\$25 for non-members',
  certificateLabel: '1.5 CE credits available',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingAssessmentSkillsEvent = EventModel(
  id: 'training-005',
  title: 'Behavioral Health Assessment Skills',
  description:
      'Strengthen intake interviews, risk screening, and diagnostic formulation for accurate treatment planning.',
  category: 'Course',
  imageUrl:
      'https://images.pexels.com/photos/3958426/pexels-photo-3958426.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, August 19, 2025',
  timeLabel: '1:00 PM – 4:00 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '38 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'A thorough assessment is the foundation of effective care. This course covers structured and semi-structured interviewing, mental status exams, standardized measures, and how to turn assessment findings into a clear case formulation and measurable treatment goals.',
  learningObjectives: [
    'Conduct a structured biopsychosocial intake interview',
    'Perform and document a mental status exam',
    'Select appropriate standardized assessment measures',
    'Translate assessment findings into measurable treatment goals',
  ],
  costLabel: 'Free for community members',
  certificateLabel: 'Certificate of completion provided',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingCrisisInterventionEvent = EventModel(
  id: 'training-006',
  title: 'Crisis Intervention and Suicide Prevention',
  description:
      'Recognize warning signs, assess risk, and respond confidently to clients in acute crisis.',
  category: 'Workshop',
  imageUrl:
      'https://images.pexels.com/photos/7579104/pexels-photo-7579104.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, September 9, 2025',
  timeLabel: '10:00 AM – 1:00 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '89 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Every clinician needs a clear plan for responding to crisis. This workshop covers risk and protective factors, structured risk assessment, collaborative safety planning, de-escalation techniques, and how to connect clients with crisis resources such as the 988 Suicide & Crisis Lifeline.',
  learningObjectives: [
    'Identify warning signs, risk factors, and protective factors',
    'Use a structured approach to suicide risk assessment',
    'Develop collaborative safety plans with clients',
    'Apply de-escalation skills and connect clients to crisis resources',
  ],
  costLabel: 'Free for community members',
  certificateLabel: '3 CE credits available',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingCbtEssentialsEvent = EventModel(
  id: 'training-007',
  title: 'Cognitive Behavioral Therapy (CBT) Essentials',
  description:
      'Core CBT concepts and hands-on techniques you can start using in sessions right away.',
  category: 'Course',
  imageUrl:
      'https://images.pexels.com/photos/4098374/pexels-photo-4098374.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, September 23, 2025',
  timeLabel: '11:00 AM – 2:00 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '76 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'CBT is one of the most widely researched forms of psychotherapy. This course introduces the cognitive model, session structure, and practical techniques such as thought records, cognitive restructuring, and behavioral experiments, with live demonstrations and practice exercises.',
  learningObjectives: [
    'Explain the cognitive model and how it guides treatment',
    'Structure a CBT session with agenda setting and homework review',
    'Use thought records and cognitive restructuring with clients',
    'Design behavioral experiments to test unhelpful beliefs',
  ],
  costLabel: '\$40 for non-members',
  certificateLabel: '3 CE credits available',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingChildrenAdolescentsEvent = EventModel(
  id: 'training-008',
  title: 'Supporting Children and Adolescents',
  description:
      'Developmentally appropriate strategies for engaging young clients and working alongside families and schools.',
  category: 'Webinar',
  imageUrl:
      'https://images.pexels.com/photos/3958407/pexels-photo-3958407.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, October 7, 2025',
  timeLabel: '3:00 PM – 4:30 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '57 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Young clients need approaches that match their developmental stage. This webinar covers building rapport with children and teens, play- and activity-based interventions, involving caregivers in treatment, and coordinating with schools while protecting confidentiality.',
  learningObjectives: [
    'Adapt interventions to different developmental stages',
    'Build rapport and engagement with children and adolescents',
    'Involve parents and caregivers effectively in treatment',
    'Coordinate with schools while maintaining confidentiality',
  ],
  costLabel: 'Free for community members',
  certificateLabel: 'Certificate of completion provided',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingEthicsBoundariesEvent = EventModel(
  id: 'training-009',
  title: 'Ethics and Professional Boundaries',
  description:
      'Navigate dual relationships, confidentiality, and everyday ethical dilemmas in behavioral health practice.',
  category: 'Workshop',
  imageUrl:
      'https://images.pexels.com/photos/4098232/pexels-photo-4098232.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, October 21, 2025',
  timeLabel: '12:00 PM – 2:00 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '93 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Ethical questions come up in every practice, from social media contact to gifts from clients. This workshop reviews core ethical principles, confidentiality and its limits, managing dual relationships, and a step-by-step decision-making model applied to realistic case scenarios.',
  learningObjectives: [
    'Review core ethical principles in behavioral health',
    'Understand confidentiality, informed consent, and their limits',
    'Recognize and manage dual relationships and boundary crossings',
    'Apply an ethical decision-making model to case scenarios',
  ],
  costLabel: 'Free for community members',
  certificateLabel: '2 CE credits (Ethics) available',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingMindfulnessEvent = EventModel(
  id: 'training-010',
  title: 'Mindfulness-Based Clinical Interventions',
  description:
      'Bring mindfulness practices into therapy to help clients manage stress, rumination, and emotional reactivity.',
  category: 'Webinar',
  imageUrl:
      'https://images.pexels.com/photos/5217851/pexels-photo-5217851.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, November 4, 2025',
  timeLabel: '11:00 AM – 12:30 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '45 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Mindfulness-based approaches such as MBSR and MBCT have strong research support for stress, anxiety, and recurrent depression. This webinar introduces the core concepts, guides participants through short practices, and shows how to introduce mindfulness to clients in a safe, accessible way.',
  learningObjectives: [
    'Understand the research base behind MBSR and MBCT',
    'Lead brief mindfulness exercises within a session',
    'Adapt mindfulness practices for trauma-sensitive care',
    'Help clients build a sustainable home practice',
  ],
  costLabel: 'Free for community members',
  certificateLabel: 'Certificate of completion provided',
  platformDetail: 'Live Online (Zoom)',
);

EventModel trainingSubstanceUseEvent = EventModel(
  id: 'training-011',
  title: 'Substance Use and Recovery Support',
  description:
      'Person-centered strategies for supporting clients through substance use treatment and long-term recovery.',
  category: 'Course',
  imageUrl:
      'https://images.pexels.com/photos/3958374/pexels-photo-3958374.jpeg?auto=compress&cs=tinysrgb&w=600',
  dateLabel: 'Tuesday, November 18, 2025',
  timeLabel: '1:00 PM – 3:00 PM (EST)',
  location: 'Online Event',
  attendeeCountLabel: '61 attendees',
  attendeeAvatarUrls: [],
  status: EventStatus.past,
  format: EventFormat.online,
  longDescription:
      'Recovery is rarely a straight line. This course covers the stages of change, motivational interviewing techniques, harm-reduction principles, relapse prevention planning, and how to connect clients with peer and community recovery supports.',
  learningObjectives: [
    'Apply the stages of change model to treatment planning',
    'Use core motivational interviewing skills',
    'Understand harm-reduction principles and their role in care',
    'Build relapse prevention plans and connect clients to peer support',
  ],
  costLabel: '\$30 for non-members',
  certificateLabel: '2 CE credits available',
  platformDetail: 'Live Online (Zoom)',
);

/// All Training Programs shown on TrainingProgramsListScreen.
/// Add a new `EventModel` constant above and list it here — the list screen
/// picks it up automatically.
List<EventModel> trainingPrograms = [
  trainingDetailsEvent,
  trainingDepressionEvent,
  trainingTraumaInformedCareEvent,
  trainingPtsdEvent,
  trainingAssessmentSkillsEvent,
  trainingCrisisInterventionEvent,
  trainingCbtEssentialsEvent,
  trainingChildrenAdolescentsEvent,
  trainingEthicsBoundariesEvent,
  trainingMindfulnessEvent,
  trainingSubstanceUseEvent,
];
