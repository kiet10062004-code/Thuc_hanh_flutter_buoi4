class Grade {
  final String id;
  final String studentId;
  final String subject;
  final double score;

  Grade({
    required this.id,
    required this.studentId,
    required this.subject,
    required this.score,
  });

  factory Grade.fromMap(Map<String, dynamic> map, String id) {
    return Grade(
      id: id,
      studentId: map['studentId'] ?? '',
      subject: map['subject'] ?? '',
      score: (map['score'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {'studentId': studentId, 'subject': subject, 'score': score};
  }
}
