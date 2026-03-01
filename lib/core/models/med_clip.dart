class MedClip {
  final int id;
  final String title;
  final String docName;
  final String docSpec;
  final String docAv;
  final String emoji;
  final String category; // 'foryou', 'following', 'trending'
  final int likes;
  final int comments;
  final String videoUrl;

  const MedClip({
    required this.id,
    required this.title,
    required this.docName,
    required this.docSpec,
    required this.docAv,
    this.emoji = '🩺',
    this.category = 'foryou',
    this.likes = 120,
    this.comments = 30,
    this.videoUrl = '',
  });
}
