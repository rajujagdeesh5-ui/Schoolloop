import 'package:hive_flutter/hive_flutter.dart';

class DatabaseService {
  static const String _usersBox = 'users';
  static const String _schoolsBox = 'schools';
  static const String _lessonsBox = 'lessons';
  static const String _progressBox = 'progress';
  static const String _badgesBox = 'badges';
  static const String _studentBadgesBox = 'student_badges';
  static const String _assignmentsBox = 'assignments';

  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    await Hive.initFlutter();
    
    // Open all boxes
    await Hive.openBox(_usersBox);
    await Hive.openBox(_schoolsBox);
    await Hive.openBox(_lessonsBox);
    await Hive.openBox(_progressBox);
    await Hive.openBox(_badgesBox);
    await Hive.openBox(_studentBadgesBox);
    await Hive.openBox(_assignmentsBox);

    _initialized = true;

    // Initialize demo data if boxes are empty
    if (Hive.box(_schoolsBox).isEmpty) {
      await _initializeDemoData();
    }
  }

  Future<void> _initializeDemoData() async {
    final now = DateTime.now();

    // Create demo school
    final schoolBox = Hive.box(_schoolsBox);
    final demoSchool = {
      'id': 'school_greenfield',
      'name': 'Greenfield International School',
      'address': 'Bandra West, Mumbai',
      'city': 'Mumbai',
      'state': 'Maharashtra',
      'country': 'India',
      'logoUrl': null,
      'primaryColor': '#2196F3',
      'secondaryColor': '#FFC107',
      'motto': 'Excellence in Education, Character in Life',
      'supportedGrades': ['K', '5', '6', '7', '8', '9', '10'],
      'subscriptionStartDate': now.toIso8601String(),
      'subscriptionEndDate': now.add(const Duration(days: 365)).toIso8601String(),
      'totalStudents': 450,
      'totalTeachers': 45,
      'isPremium': true,
      'features': {
        'ai_tutor': true,
        'advanced_analytics': true,
        'parent_portal': true,
      },
    };
    await schoolBox.put('school_greenfield', demoSchool);

    // Create demo users
    final usersBox = Hive.box(_usersBox);
    
    // Demo student
    final demoStudent = {
      'id': 'student_001',
      'studentId': 'GF2024001',
      'pin': '1234', // In production, this would be hashed
      'name': 'Arjun Sharma',
      'email': 'arjun.sharma@greenfield.edu',
      'role': 'UserRole.student',
      'schoolId': 'school_greenfield',
      'grade': '8',
      'section': 'A',
      'parentId': 'parent_001',
      'childrenIds': null,
      'createdAt': now.toIso8601String(),
      'lastLogin': now.toIso8601String(),
      'avatarUrl': null,
      'streakDays': 5,
      'totalPoints': 250,
      'isPremium': false,
    };
    await usersBox.put('student_001', demoStudent);

    // Demo teacher
    final demoTeacher = {
      'id': 'teacher_001',
      'studentId': 'GF_T_001',
      'pin': '5678',
      'name': 'Mrs. Priya Mehta',
      'email': 'priya.mehta@greenfield.edu',
      'role': 'UserRole.teacher',
      'schoolId': 'school_greenfield',
      'grade': null,
      'section': null,
      'parentId': null,
      'childrenIds': null,
      'createdAt': now.toIso8601String(),
      'lastLogin': now.toIso8601String(),
      'avatarUrl': null,
      'streakDays': 0,
      'totalPoints': 0,
      'isPremium': false,
    };
    await usersBox.put('teacher_001', demoTeacher);

    // Demo parent
    final demoParent = {
      'id': 'parent_001',
      'studentId': 'GF_P_001',
      'pin': '9999',
      'name': 'Mr. Rajesh Sharma',
      'email': 'rajesh.sharma@gmail.com',
      'role': 'UserRole.parent',
      'schoolId': 'school_greenfield',
      'grade': null,
      'section': null,
      'parentId': null,
      'childrenIds': ['student_001'],
      'createdAt': now.toIso8601String(),
      'lastLogin': now.toIso8601String(),
      'avatarUrl': null,
      'streakDays': 0,
      'totalPoints': 0,
      'isPremium': true,
    };
    await usersBox.put('parent_001', demoParent);

    // Create demo lessons - I'll add these next
    await _initializeLessons();
    
    // Create demo badges
    await _initializeBadges();
  }

  Future<void> _initializeLessons() async {
    final lessonsBox = Hive.box(_lessonsBox);
    final now = DateTime.now();

    // Mathematics lessons for different grades
    final mathLessons = [
      // Grade 5
      {
        'id': 'lesson_math_5_1',
        'title': 'Introduction to Fractions',
        'description': 'Learn what fractions are and how to represent parts of a whole',
        'subject': 'Subject.mathematics',
        'grade': '5',
        'type': 'LessonType.interactive',
        'durationMinutes': 8,
        'content': '''
# Introduction to Fractions

A **fraction** represents a part of a whole. It has two parts:
- **Numerator**: The top number (how many parts we have)
- **Denominator**: The bottom number (total equal parts)

## Example:
If you cut a pizza into 8 equal slices and eat 3, you ate **3/8** of the pizza.

## Practice:
Look at the shapes divided into equal parts. Can you identify the fractions?
        ''',
        'videoUrl': null,
        'thumbnailUrl': null,
        'quiz': [
          {
            'id': 'q1',
            'questionText': 'In the fraction 3/4, which number is the numerator?',
            'options': ['4', '3', '7', '1'],
            'correctAnswerIndex': 1,
            'explanation': 'The numerator is the top number, which is 3.',
            'points': 5,
          },
          {
            'id': 'q2',
            'questionText': 'If a cake is cut into 6 equal pieces and you eat 2 pieces, what fraction did you eat?',
            'options': ['1/6', '2/6', '4/6', '2/8'],
            'correctAnswerIndex': 1,
            'explanation': 'You ate 2 out of 6 pieces, which is 2/6.',
            'points': 5,
          },
        ],
        'learningObjectives': [
          'Understand what a fraction represents',
          'Identify numerator and denominator',
          'Represent parts of a whole as fractions',
        ],
        'keywords': ['fractions', 'numerator', 'denominator', 'parts', 'whole'],
        'curriculumAlignment': 'NCERT Class 5 - Chapter 4: Parts and Wholes',
        'pointsReward': 15,
        'createdAt': now.toIso8601String(),
        'createdBy': 'teacher_001',
        'isPremium': false,
        'viewCount': 45,
        'averageRating': 4.5,
      },
      // Grade 8
      {
        'id': 'lesson_math_8_1',
        'title': 'Linear Equations in One Variable',
        'description': 'Master solving linear equations with one unknown',
        'subject': 'Subject.mathematics',
        'grade': '8',
        'type': 'LessonType.interactive',
        'durationMinutes': 10,
        'content': '''
# Linear Equations in One Variable

A **linear equation** is an equation where the highest power of the variable is 1.

## General Form:
**ax + b = c**

## Steps to Solve:
1. Simplify both sides
2. Move all terms with variables to one side
3. Move constants to the other side
4. Divide to isolate the variable

## Example:
Solve: **3x + 5 = 14**
- Subtract 5: **3x = 9**
- Divide by 3: **x = 3**

## Check:
3(3) + 5 = 9 + 5 = 14 ✓
        ''',
        'videoUrl': null,
        'thumbnailUrl': null,
        'quiz': [
          {
            'id': 'q1',
            'questionText': 'Solve for x: 2x + 6 = 14',
            'options': ['x = 2', 'x = 4', 'x = 8', 'x = 10'],
            'correctAnswerIndex': 1,
            'explanation': 'Subtract 6: 2x = 8, then divide by 2: x = 4',
            'points': 10,
          },
          {
            'id': 'q2',
            'questionText': 'Solve for x: 5x - 3 = 12',
            'options': ['x = 3', 'x = 15', 'x = 5', 'x = 9'],
            'correctAnswerIndex': 0,
            'explanation': 'Add 3: 5x = 15, then divide by 5: x = 3',
            'points': 10,
          },
        ],
        'learningObjectives': [
          'Understand linear equations',
          'Apply steps to solve equations',
          'Verify solutions',
        ],
        'keywords': ['algebra', 'equations', 'variables', 'solving'],
        'curriculumAlignment': 'NCERT Class 8 - Chapter 2: Linear Equations',
        'pointsReward': 20,
        'createdAt': now.toIso8601String(),
        'createdBy': 'teacher_001',
        'isPremium': false,
        'viewCount': 78,
        'averageRating': 4.7,
      },
    ];

    // Science lessons
    final scienceLessons = [
      {
        'id': 'lesson_sci_6_1',
        'title': 'The Solar System',
        'description': 'Explore planets, stars, and our amazing Solar System',
        'subject': 'Subject.science',
        'grade': '6',
        'type': 'LessonType.interactive',
        'durationMinutes': 12,
        'content': '''
# The Solar System

Our Solar System consists of:
- **1 Star**: The Sun
- **8 Planets**: Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus, Neptune
- **Dwarf Planets**: Pluto, Eris, and others
- **Moons, Asteroids, and Comets**

## The Sun
- Center of our Solar System
- A massive ball of hot gas
- Provides light and heat to all planets

## Inner Planets (Rocky)
1. **Mercury** - Smallest, closest to Sun
2. **Venus** - Hottest planet
3. **Earth** - Our home, has life
4. **Mars** - The Red Planet

## Outer Planets (Gas Giants)
5. **Jupiter** - Largest planet
6. **Saturn** - Beautiful rings
7. **Uranus** - Tilted rotation
8. **Neptune** - Farthest planet
        ''',
        'videoUrl': null,
        'thumbnailUrl': null,
        'quiz': [
          {
            'id': 'q1',
            'questionText': 'How many planets are in our Solar System?',
            'options': ['7', '8', '9', '10'],
            'correctAnswerIndex': 1,
            'explanation': 'There are 8 planets in our Solar System.',
            'points': 5,
          },
          {
            'id': 'q2',
            'questionText': 'Which planet is known as the Red Planet?',
            'options': ['Venus', 'Mars', 'Jupiter', 'Mercury'],
            'correctAnswerIndex': 1,
            'explanation': 'Mars is called the Red Planet due to its reddish appearance.',
            'points': 5,
          },
          {
            'id': 'q3',
            'questionText': 'Which is the largest planet?',
            'options': ['Earth', 'Saturn', 'Jupiter', 'Neptune'],
            'correctAnswerIndex': 2,
            'explanation': 'Jupiter is the largest planet in our Solar System.',
            'points': 5,
          },
        ],
        'learningObjectives': [
          'Identify planets in the Solar System',
          'Understand the structure of the Solar System',
          'Differentiate between inner and outer planets',
        ],
        'keywords': ['solar system', 'planets', 'sun', 'astronomy', 'space'],
        'curriculumAlignment': 'NCERT Class 6 - Chapter 12: Our Solar System',
        'pointsReward': 18,
        'createdAt': now.toIso8601String(),
        'createdBy': 'teacher_001',
        'isPremium': false,
        'viewCount': 92,
        'averageRating': 4.8,
      },
    ];

    // English lessons
    final englishLessons = [
      {
        'id': 'lesson_eng_7_1',
        'title': 'Parts of Speech: Nouns',
        'description': 'Learn about nouns and their types',
        'subject': 'Subject.english',
        'grade': '7',
        'type': 'LessonType.interactive',
        'durationMinutes': 9,
        'content': '''
# Parts of Speech: Nouns

A **noun** is a word that names a person, place, thing, or idea.

## Types of Nouns:

### 1. Common Nouns
General names (not capitalized unless at start of sentence)
- Examples: boy, city, school, dog

### 2. Proper Nouns
Specific names (always capitalized)
- Examples: Arjun, Mumbai, Greenfield School, Tiger

### 3. Collective Nouns
Groups of people or things
- Examples: team, family, flock, class

### 4. Abstract Nouns
Ideas, qualities, or feelings (you can't touch them)
- Examples: happiness, freedom, courage, love

## Practice:
Identify the type of noun in these sentences:
1. **Mumbai** is a big city. (Proper Noun)
2. The **team** won the match. (Collective Noun)
3. Her **kindness** is admirable. (Abstract Noun)
        ''',
        'videoUrl': null,
        'thumbnailUrl': null,
        'quiz': [
          {
            'id': 'q1',
            'questionText': 'What type of noun is "Delhi"?',
            'options': ['Common Noun', 'Proper Noun', 'Collective Noun', 'Abstract Noun'],
            'correctAnswerIndex': 1,
            'explanation': 'Delhi is a specific place name, so it\'s a Proper Noun.',
            'points': 5,
          },
          {
            'id': 'q2',
            'questionText': 'Identify the collective noun: "The flock of birds flew away."',
            'options': ['birds', 'flock', 'flew', 'away'],
            'correctAnswerIndex': 1,
            'explanation': 'Flock is a collective noun representing a group of birds.',
            'points': 5,
          },
        ],
        'learningObjectives': [
          'Define what a noun is',
          'Identify different types of nouns',
          'Use nouns correctly in sentences',
        ],
        'keywords': ['grammar', 'nouns', 'parts of speech', 'English'],
        'curriculumAlignment': 'NCERT Class 7 - Chapter 1: Grammar Basics',
        'pointsReward': 15,
        'createdAt': now.toIso8601String(),
        'createdBy': 'teacher_001',
        'isPremium': false,
        'viewCount': 65,
        'averageRating': 4.6,
      },
    ];

    // Store all lessons
    for (var lesson in [...mathLessons, ...scienceLessons, ...englishLessons]) {
      await lessonsBox.put(lesson['id'], lesson);
    }
  }

  Future<void> _initializeBadges() async {
    final badgesBox = Hive.box(_badgesBox);

    final badges = [
      {
        'id': 'badge_streak_3',
        'name': '3-Day Streak',
        'description': 'Complete lessons for 3 days in a row',
        'iconName': 'local_fire_department',
        'category': 'streak',
        'pointsRequired': 0,
        'condition': 'Login and complete at least 1 lesson for 3 consecutive days',
      },
      {
        'id': 'badge_first_lesson',
        'name': 'First Steps',
        'description': 'Complete your first lesson',
        'iconName': 'school',
        'category': 'achievement',
        'pointsRequired': 0,
        'condition': 'Complete any lesson',
      },
      {
        'id': 'badge_math_master',
        'name': 'Math Master',
        'description': 'Complete 10 mathematics lessons',
        'iconName': 'calculate',
        'category': 'mastery',
        'pointsRequired': 0,
        'condition': 'Complete 10 math lessons with at least 80% score',
      },
      {
        'id': 'badge_science_explorer',
        'name': 'Science Explorer',
        'description': 'Complete 10 science lessons',
        'iconName': 'science',
        'category': 'mastery',
        'pointsRequired': 0,
        'condition': 'Complete 10 science lessons with at least 80% score',
      },
      {
        'id': 'badge_100_points',
        'name': 'Century',
        'description': 'Earn 100 total points',
        'iconName': 'star',
        'category': 'achievement',
        'pointsRequired': 100,
        'condition': 'Accumulate 100 points from lessons and quizzes',
      },
    ];

    for (var badge in badges) {
      await badgesBox.put(badge['id'], badge);
    }
  }

  // Helper methods to access boxes
  Box get usersBox => Hive.box(_usersBox);
  Box get schoolsBox => Hive.box(_schoolsBox);
  Box get lessonsBox => Hive.box(_lessonsBox);
  Box get progressBox => Hive.box(_progressBox);
  Box get badgesBox => Hive.box(_badgesBox);
  Box get studentBadgesBox => Hive.box(_studentBadgesBox);
  Box get assignmentsBox => Hive.box(_assignmentsBox);
}
