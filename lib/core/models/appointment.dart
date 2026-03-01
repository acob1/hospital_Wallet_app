class Appointment {
  final String id;
  final String docName;
  final String spec;
  final String type;
  final String date;
  final String time;
  final String status;

  const Appointment({
    required this.id,
    required this.docName,
    required this.spec,
    required this.type,
    required this.date,
    required this.time,
    required this.status,
  });
}
