class Flashcard {
  final String id;
  String question;
  String answer;
  String category;

  Flashcard({
    required this.id,
    required this.question,
    required this.answer,
    this.category = 'General',
  });

  Flashcard copyWith({
    String? id,
    String? question,
    String? answer,
    String? category,
  }) {
    return Flashcard(
      id: id ?? this.id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      category: category ?? this.category,
    );
  }
}
