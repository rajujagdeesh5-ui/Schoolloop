import 'package:flutter/material.dart';
import '../services/database_service.dart';
import 'lesson_detail_screen.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _db = DatabaseService();
  List<Map<String, dynamic>> _allLessons = [];
  String _selectedGrade = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadLessons();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadLessons() {
    final lessonsBox = _db.lessonsBox;
    final lessons = <Map<String, dynamic>>[];
    
    for (var key in lessonsBox.keys) {
      final lesson = lessonsBox.get(key) as Map<dynamic, dynamic>;
      lessons.add(Map<String, dynamic>.from(lesson));
    }

    setState(() {
      _allLessons = lessons;
    });
  }

  List<Map<String, dynamic>> _filterLessons(String subject) {
    return _allLessons.where((lesson) {
      final matchesSubject = lesson['subject'] == 'Subject.$subject';
      final matchesGrade = _selectedGrade == 'All' || lesson['grade'] == _selectedGrade;
      return matchesSubject && matchesGrade;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Grade Filter
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[100],
          child: Row(
            children: [
              const Text(
                'Grade:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'K', '5', '6', '7', '8', '9', '10'].map((grade) {
                      final isSelected = _selectedGrade == grade;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(grade),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedGrade = grade;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Tabs
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Mathematics'),
            Tab(text: 'Science'),
            Tab(text: 'English'),
          ],
        ),
        
        // Tab Views
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildLessonsList('mathematics'),
              _buildLessonsList('science'),
              _buildLessonsList('english'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLessonsList(String subject) {
    final lessons = _filterLessons(subject);

    if (lessons.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school_outlined, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No lessons available',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lessons.length,
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return _buildLessonCard(lesson);
      },
    );
  }

  Widget _buildLessonCard(Map<String, dynamic> lesson) {
    Color subjectColor;
    IconData subjectIcon;
    
    switch (lesson['subject']) {
      case 'Subject.mathematics':
        subjectColor = Colors.blue;
        subjectIcon = Icons.calculate;
        break;
      case 'Subject.science':
        subjectColor = Colors.green;
        subjectIcon = Icons.science;
        break;
      case 'Subject.english':
        subjectColor = Colors.purple;
        subjectIcon = Icons.menu_book;
        break;
      default:
        subjectColor = Colors.grey;
        subjectIcon = Icons.school;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LessonDetailScreen(lesson: lesson),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Subject Icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: subjectColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  subjectIcon,
                  color: subjectColor,
                  size: 28,
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Lesson Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      lesson['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 4),
                    
                    // Description
                    Text(
                      lesson['description'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Metadata
                    Row(
                      children: [
                        Icon(Icons.grade, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          'Grade ${lesson['grade']}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          '${lesson['durationMinutes']} min',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          '${lesson['pointsReward']} pts',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
