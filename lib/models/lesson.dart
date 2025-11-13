enum Subject { mathematics, science, english }

enum LessonType { video, interactive, quiz, reading }

class Lesson {
  String id;
  String title;
  String description;
  Subject subject;
  String grade; // K, 5, 6, 7, 8, 9, 10
  LessonType type;
  int durationMinutes;
  String content; // HTML or markdown content
  String? videoUrl;
  String? thumbnailUrl;
  List<Question>? quiz; // Embedded quiz questions
  List<String> learningObjectives;
  List<String> keywords;
  String curriculumAlignment; // CBSE/NCERT chapter/topic
  int pointsReward;
  DateTime createdAt;
  String createdBy; // Teacher ID
  bool isPremium;
  int viewCount;
  double averageRating;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.subject,
    required this.grade,
    required this.type,
    required this.durationMinutes,
    required this.content,
    this.videoUrl,
    this.thumbnailUrl,
    this.quiz,
    required this.learningObjectives,
    required this.keywords,
    required this.curriculumAlignment,
    this.pointsReward = 10,
    required this.createdAt,
    required this.createdBy,
    this.isPremium = false,
    this.viewCount = 0,
    this.averageRating = 0.0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'subject': subject.toString(),
      'grade': grade,
      'type': type.toString(),
      'durationMinutes': durationMinutes,
      'content': content,
      'videoUrl': videoUrl,
      'thumbnailUrl': thumbnailUrl,
      'quiz': quiz?.map((q) => q.toMap()).toList(),
      'learningObjectives': learningObjectives,
      'keywords': keywords,
      'curriculumAlignment': curriculumAlignment,
      'pointsReward': pointsReward,
      'createdAt': createdAt.toIso8601String(),
      'createdBy': createdBy,
      'isPremium': isPremium,
      'viewCount': viewCount,
      'averageRating': averageRating,
    };
  }

  factory Lesson.fromMap(Map<String, dynamic> map) {
    return Lesson(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      subject: Subject.values.firstWhere((e) => e.toString() == map['subject']),
      grade: map['grade'],
      type: LessonType.values.firstWhere((e) => e.toString() == map['type']),
      durationMinutes: map['durationMinutes'],
      content: map['content'],
      videoUrl: map['videoUrl'],
      thumbnailUrl: map['thumbnailUrl'],
      quiz: map['quiz'] != null
          ? (map['quiz'] as List).map((q) => Question.fromMap(q)).toList()
          : null,
      learningObjectives: List<String>.from(map['learningObjectives']),
      keywords: List<String>.from(map['keywords']),
      curriculumAlignment: map['curriculumAlignment'],
      pointsReward: map['pointsReward'] ?? 10,
      createdAt: DateTime.parse(map['createdAt']),
      createdBy: map['createdBy'],
      isPremium: map['isPremium'] ?? false,
      viewCount: map['viewCount'] ?? 0,
      averageRating: (map['averageRating'] ?? 0.0).toDouble(),
    );
  }
}

class Question {
  String id;
  String questionText;
  List<String> options;
  int correctAnswerIndex;
  String? explanation;
  int points;

  Question({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    this.explanation,
    this.points = 5,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'questionText': questionText,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'explanation': explanation,
      'points': points,
    };
  }

  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      id: map['id'],
      questionText: map['questionText'],
      options: List<String>.from(map['options']),
      correctAnswerIndex: map['correctAnswerIndex'],
      explanation: map['explanation'],
      points: map['points'] ?? 5,
    );
  }
}
