import 'flashcard.dart';

List<Flashcard> getSampleFlashcards() {
  return [
    Flashcard(
      id: '1',
      question: 'What is Flutter?',
      answer: 'Flutter is Google\'s open-source UI software development kit used to build cross-platform applications for mobile, web, and desktop from a single codebase.',
      category: 'Technology',
    ),
    Flashcard(
      id: '2',
      question: 'What programming language is used by Flutter?',
      answer: 'Dart, an object-oriented, class-based, garbage-collected language developed by Google.',
      category: 'Technology',
    ),
    Flashcard(
      id: '3',
      question: 'What is the capital of France?',
      answer: 'Paris',
      category: 'Geography',
    ),
    Flashcard(
      id: '4',
      question: 'What is the largest planet in our solar system?',
      answer: 'Jupiter',
      category: 'Science',
    ),
    Flashcard(
      id: '5',
      question: 'What does HTTP stand for?',
      answer: 'Hypertext Transfer Protocol',
      category: 'Technology',
    ),
    Flashcard(
      id: '6',
      question: 'What is the chemical symbol for Gold?',
      answer: 'Au (from Latin: Aurum)',
      category: 'Science',
    ),
  ];
}
