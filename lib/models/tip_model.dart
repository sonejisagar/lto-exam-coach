class TipModel {
  final String id;
  final String title;
  final String content;
  final String? titleFil;
  final String? contentFil;

  const TipModel({
    required this.id,
    required this.title,
    required this.content,
    this.titleFil,
    this.contentFil,
  });

  String titleFor(bool fil) => fil ? (titleFil ?? title) : title;
  String contentFor(bool fil) => fil ? (contentFil ?? content) : content;
}
