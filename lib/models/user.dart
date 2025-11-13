enum UserRole { student, teacher, parent, admin }

class User {
  String id;
  String studentId; // For Student ID + PIN authentication
  String pin; // 4-digit PIN (hashed)
  String name;
  String email;
  UserRole role;
  String schoolId;
  String? grade; // K, 5, 6, 7, 8, 9, 10
  String? section; // A, B, C, etc.
  String? parentId; // Link to parent account
  List<String>? childrenIds; // For parent accounts
  DateTime createdAt;
  DateTime lastLogin;
  String? avatarUrl;
  int streakDays;
  int totalPoints;
  bool isPremium;

  User({
    required this.id,
    required this.studentId,
    required this.pin,
    required this.name,
    required this.email,
    required this.role,
    required this.schoolId,
    this.grade,
    this.section,
    this.parentId,
    this.childrenIds,
    required this.createdAt,
    required this.lastLogin,
    this.avatarUrl,
    this.streakDays = 0,
    this.totalPoints = 0,
    this.isPremium = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'studentId': studentId,
      'pin': pin,
      'name': name,
      'email': email,
      'role': role.toString(),
      'schoolId': schoolId,
      'grade': grade,
      'section': section,
      'parentId': parentId,
      'childrenIds': childrenIds,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin.toIso8601String(),
      'avatarUrl': avatarUrl,
      'streakDays': streakDays,
      'totalPoints': totalPoints,
      'isPremium': isPremium,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      studentId: map['studentId'],
      pin: map['pin'],
      name: map['name'],
      email: map['email'],
      role: UserRole.values.firstWhere(
        (e) => e.toString() == map['role'],
        orElse: () => UserRole.student,
      ),
      schoolId: map['schoolId'],
      grade: map['grade'],
      section: map['section'],
      parentId: map['parentId'],
      childrenIds: map['childrenIds'] != null
          ? List<String>.from(map['childrenIds'])
          : null,
      createdAt: DateTime.parse(map['createdAt']),
      lastLogin: DateTime.parse(map['lastLogin']),
      avatarUrl: map['avatarUrl'],
      streakDays: map['streakDays'] ?? 0,
      totalPoints: map['totalPoints'] ?? 0,
      isPremium: map['isPremium'] ?? false,
    );
  }
}
