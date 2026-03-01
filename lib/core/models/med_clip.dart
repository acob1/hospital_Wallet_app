class MedClip {
  final int id;
  final String title;
  final String docName;
  final String docSpec;
  final String docAv;
  final String emoji;

  const MedClip({
    required this.id,
    required this.title,
    required this.docName,
    required this.docSpec,
    required this.docAv,
    this.emoji = '🩺',
  });
}
