class FollowUp {
  final String id;
  final String docName;
  final String spec;
  final String reason;
  final String date;
  final String time;
  final String type; // 'scheduled' | 'recommended' | 'completed'
  final String? note;

  const FollowUp({
    required this.id,
    required this.docName,
    required this.spec,
    required this.reason,
    required this.date,
    required this.time,
    required this.type,
    this.note,
  });
}
