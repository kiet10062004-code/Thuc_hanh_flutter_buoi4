class Schedule {
  final String id;
  final String subject;
  final String day;
  final String time;

  Schedule({
    required this.id,
    required this.subject,
    required this.day,
    required this.time,
  });

  factory Schedule.fromMap(Map<String, dynamic> map, String id) {
    return Schedule(
      id: id,
      subject: map['subject'] ?? '',
      day: map['day'] ?? '',
      time: map['time'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'subject': subject, 'day': day, 'time': time};
  }
}
