class School {
  String id;
  String name;
  String address;
  String city;
  String state;
  String country;
  String? logoUrl;
  String primaryColor; // Hex color code
  String secondaryColor;
  String? motto;
  List<String> supportedGrades; // K, 5, 6, 7, 8, 9, 10
  DateTime subscriptionStartDate;
  DateTime subscriptionEndDate;
  int totalStudents;
  int totalTeachers;
  bool isPremium;
  Map<String, dynamic>? features; // Enabled features

  School({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    this.logoUrl,
    required this.primaryColor,
    required this.secondaryColor,
    this.motto,
    required this.supportedGrades,
    required this.subscriptionStartDate,
    required this.subscriptionEndDate,
    required this.totalStudents,
    required this.totalTeachers,
    this.isPremium = false,
    this.features,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'logoUrl': logoUrl,
      'primaryColor': primaryColor,
      'secondaryColor': secondaryColor,
      'motto': motto,
      'supportedGrades': supportedGrades,
      'subscriptionStartDate': subscriptionStartDate.toIso8601String(),
      'subscriptionEndDate': subscriptionEndDate.toIso8601String(),
      'totalStudents': totalStudents,
      'totalTeachers': totalTeachers,
      'isPremium': isPremium,
      'features': features,
    };
  }

  factory School.fromMap(Map<String, dynamic> map) {
    return School(
      id: map['id'],
      name: map['name'],
      address: map['address'],
      city: map['city'],
      state: map['state'],
      country: map['country'],
      logoUrl: map['logoUrl'],
      primaryColor: map['primaryColor'],
      secondaryColor: map['secondaryColor'],
      motto: map['motto'],
      supportedGrades: List<String>.from(map['supportedGrades']),
      subscriptionStartDate: DateTime.parse(map['subscriptionStartDate']),
      subscriptionEndDate: DateTime.parse(map['subscriptionEndDate']),
      totalStudents: map['totalStudents'],
      totalTeachers: map['totalTeachers'],
      isPremium: map['isPremium'] ?? false,
      features: map['features'],
    );
  }
}
