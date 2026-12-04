import '../models/case_study_model.dart';

class CaseStudiesMockData {
  CaseStudiesMockData._();

  static List<CaseStudyModel> items = [
    CaseStudyModel(
      id: 'cs1',
      category: 'HARM REDUCTION',
      title: "Supporting a Veteran's Journey",
      description:
          'Using harm-reduction strategies to build trust and create safer-use options.',
      imageUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600&q=80',
      theme: CaseStudyTheme(
        pillBg: 0xFFD7EDE4,
        pillFg: 0xFF087F6A,
        arrowBg: 0xFFD7EDE4,
      ),
    ),
    CaseStudyModel(
      id: 'cs2',
      category: 'MOTIVATIONAL INTERVIEWING',
      title: 'Increasing Readiness for Change',
      description:
          "A client explores their goals using motivational interviewing techniques.",
      imageUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600&q=80',
      theme: CaseStudyTheme(
        pillBg: 0xFFE5D9F5,
        pillFg: 0xFF6B4EA6,
        arrowBg: 0xFFE5D9F5,
      ),
    ),
    CaseStudyModel(
      id: 'cs3',
      category: 'CO-OCCURRING CONDITIONS',
      title: 'Addressing Dual Challenges',
      description:
          'Integrating mental health and substance use support in a coordinated care plan.',
      imageUrl:
          'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=600&q=80',
      theme: CaseStudyTheme(
        pillBg: 0xFFFAD9C3,
        pillFg: 0xFFD97706,
        arrowBg: 0xFFFAD9C3,
      ),
    ),
    CaseStudyModel(
      id: 'cs4',
      category: 'RELAPSE PREVENTION',
      title: 'Building Long-Term Stability',
      description:
          'Developing practical strategies to maintain progress and prevent relapse.',
      imageUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=600&q=80',
      theme: CaseStudyTheme(
        pillBg: 0xFFD6E4F5,
        pillFg: 0xFF2F80C7,
        arrowBg: 0xFFD6E4F5,
      ),
    ),
    CaseStudyModel(
      id: 'cs5',
      category: 'YOUTH SUPPORT',
      title: 'Early Intervention for Better Outcomes',
      description: 'Using evidence-based tools to support youth at risk.',
      imageUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=600&q=80',
      theme: CaseStudyTheme(
        pillBg: 0xFFD7EDE4,
        pillFg: 0xFF087F6A,
        arrowBg: 0xFFD7EDE4,
      ),
    ),
    CaseStudyModel(
      id: 'cs6',
      category: 'FAMILY INVOLVEMENT',
      title: 'Strengthening Support Systems',
      description:
          'Involving family and caregivers to improve engagement and outcomes.',
      imageUrl:
          'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=600&q=80',
      theme: CaseStudyTheme(
        pillBg: 0xFFFAD9E5,
        pillFg: 0xFFD9538A,
        arrowBg: 0xFFFAD9E5,
      ),
    ),
  ];
}
