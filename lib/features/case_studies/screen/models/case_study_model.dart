class CaseStudyModel {
  final String id;
  final String category;
  final String title;
  final String description;
  final String imageUrl;
  final CaseStudyTheme theme;

  CaseStudyModel({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.theme,
  });
}

class CaseStudyTheme {
  final int pillBg;
  final int pillFg;
  final int arrowBg;

  CaseStudyTheme({
    required this.pillBg,
    required this.pillFg,
    required this.arrowBg,
  });
}
