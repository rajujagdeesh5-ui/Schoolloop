class LessonProgress {
  String id;
  String studentId;
  String lessonId;
  DateTime startedAt;
  DateTime? completedAt;
  int progressPercent; // 0-100
  int? quizScore; // Points earned from quiz
  int? maxQuizScore; // Total possible points
  int timeSpentMinutes;
  bool isCompleted;
  int pointsEarned;
  Map<String, dynamic>? quizAnswers; // Question ID -> Answer index

  LessonProgress({
    required this.id,
    required this.studentId,
    required this.lessonId,
    required this.startedAt,
    this.completedAt,
    this.progressPercent = 0,
    this.quizScore,
    this.maxQuizScore,
    this.timeSpentMinutes = 0,
    this.isCompleted = false,
    this.pointsEarned = 0,
    this.quizAnswers,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'lessonId': lessonId,
      'startedAt': startedAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'progressPercent': progressPercent,
      'quizScore': quizScore,
      'maxQuizScore': maxQuizScore,
      'timeSpentMinutes': timeSpentMinutes,
      'isCompleted': isCompleted,
      'pointsEarned': pointsEarned,
      'quizAnswers': quizAnswers,
    };
  }

  factory LessonProgress.fromMap(Map<String, dynamic> map) {
    return LessonProgress(
      id: map['id'],
      studentId: map['studentId'],
      lessonId: map['lessonId'],
      startedAt: DateTime.parse(map['startedAt']),
      completedAt:
          map['completedAt'] != null ? DateTime.parse(map['completedAt']) : null,
      progressPercent: map['progressPercent'] ?? 0,
      quizScore: map['quizScore'],
      maxQuizScore: map['maxQuizScore'],
      timeSpentMinutes: map['timeSpentMinutes'] ?? 0,
      isCompleted: map['isCompleted'] ?? false,
      pointsEarned: map['pointsEarned'] ?? 0,
      quizAnswers: map['quizAnswers'],
    );
  }
}

class Badge {
  String id;
  String name;
  String description;
  String iconName; // Icon asset name
  String category; // streak, achievement, mastery, etc.
  int pointsRequired;
  String? condition; // Description of how to earn

  Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.iconName,
    required this.category,
    this.pointsRequired = 0,
    this.condition,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconName': iconName,
      'category': category,
      'pointsRequired': pointsRequired,
      'condition': condition,
    };
  }

  factory Badge.fromMap(Map<String, dynamic> map) {
    return Badge(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      iconName: map['iconName'],
      category: map['category'],
      pointsRequired: map['pointsRequired'] ?? 0,
      condition: map['condition'],
    );
  }
}

class StudentBadge {
  String id;
  String studentId;
  String badgeId;
  DateTime earnedAt;
  String? notes; // Why it was earned

  StudentBadge({
    required this.id,
    required this.studentId,
    required this.badgeId,
    required this.earnedAt,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'badgeId': badgeId,
      'earnedAt': earnedAt.toIso8601String(),
      'notes': notes,
    };
  }

  factory StudentBadge.fromMap(Map<String, dynamic> map) {
    return StudentBadge(
      id: map['id'],
      studentId: map['studentId'],
      badgeId: map['badgeId'],
      earnedAt: DateTime.parse(map['earnedAt']),
      notes: map['notes'],
    );
  }
}
