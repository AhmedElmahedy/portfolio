class ProjectModel {
  final String title;
  final String description;
  final List<String> technologies;
  final String coverImage;

  final List<String> screens;
  final String link;

  ProjectModel({
    required this.title,
    required this.description,
    required this.technologies,
    required this.coverImage,
    required this.screens,
    required this.link,
  });
}
