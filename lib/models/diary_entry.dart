class DiaryEntry {
  const DiaryEntry({
    required this.date,
    required this.text,
    required this.updatedAt,
  });

  final DateTime date;
  final String text;
  final DateTime updatedAt;

  DiaryEntry copyWith({String? text, DateTime? updatedAt}) {
    return DiaryEntry(
      date: date,
      text: text ?? this.text,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
