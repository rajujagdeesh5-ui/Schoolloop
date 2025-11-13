import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import 'package:uuid/uuid.dart';

class LessonDetailScreen extends StatefulWidget {
  final Map<String, dynamic> lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  final _authService = AuthService();
  final _db = DatabaseService();
  int _currentQuestionIndex = 0;
  final Map<String, int> _userAnswers = {};
  bool _showResults = false;

  @override
  Widget build(BuildContext context) {
    Color subjectColor;
    
    switch (widget.lesson['subject']) {
      case 'Subject.mathematics':
        subjectColor = Colors.blue;
        break;
      case 'Subject.science':
        subjectColor = Colors.green;
        break;
      case 'Subject.english':
        subjectColor = Colors.purple;
        break;
      default:
        subjectColor = Colors.grey;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson['title']),
        backgroundColor: subjectColor,
        foregroundColor: Colors.white,
      ),
      body: _showResults ? _buildResults(subjectColor) : _buildLessonContent(subjectColor),
    );
  }

  Widget _buildLessonContent(Color subjectColor) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header Card
          Container(
            color: subjectColor.withValues(alpha: 0.1),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.lesson['title'],
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.lesson['description'],
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _buildChip(Icons.grade, 'Grade ${widget.lesson['grade']}'),
                    _buildChip(Icons.access_time, '${widget.lesson['durationMinutes']} min'),
                    _buildChip(Icons.star, '${widget.lesson['pointsReward']} points'),
                  ],
                ),
              ],
            ),
          ),

          // Lesson Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Lesson Content',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  widget.lesson['content'],
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
                
                const SizedBox(height: 32),
                
                // Learning Objectives
                const Text(
                  'Learning Objectives',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...((widget.lesson['learningObjectives'] as List).map((obj) => 
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle, color: subjectColor, size: 20),
                        const SizedBox(width: 8),
                        Expanded(child: Text(obj, style: const TextStyle(fontSize: 15))),
                      ],
                    ),
                  ),
                )),
                
                const SizedBox(height: 32),
                
                // Quiz Section
                if (widget.lesson['quiz'] != null) ...[
                  const Text(
                    'Practice Quiz',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildQuizSection(subjectColor),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(IconData icon, String label) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      labelStyle: const TextStyle(fontSize: 12),
    );
  }

  Widget _buildQuizSection(Color subjectColor) {
    final quiz = widget.lesson['quiz'] as List;
    
    if (_currentQuestionIndex >= quiz.length) {
      return ElevatedButton(
        onPressed: () {
          setState(() {
            _showResults = true;
          });
          _saveProgress();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: subjectColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: const Text('View Results'),
      );
    }

    final question = quiz[_currentQuestionIndex];
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${_currentQuestionIndex + 1} of ${quiz.length}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              question['questionText'],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ...(question['options'] as List).asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isSelected = _userAnswers[question['id']] == index;
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _userAnswers[question['id']] = index;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    side: BorderSide(
                      color: isSelected ? subjectColor : Colors.grey[300]!,
                      width: isSelected ? 2 : 1,
                    ),
                    backgroundColor: isSelected 
                        ? subjectColor.withValues(alpha: 0.1)
                        : Colors.transparent,
                  ),
                  child: Text(
                    option,
                    style: TextStyle(
                      color: isSelected ? subjectColor : Colors.black,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _userAnswers.containsKey(question['id'])
                  ? () {
                      setState(() {
                        _currentQuestionIndex++;
                      });
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: subjectColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(_currentQuestionIndex == quiz.length - 1 ? 'Finish Quiz' : 'Next Question'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults(Color subjectColor) {
    final quiz = widget.lesson['quiz'] as List;
    int correctAnswers = 0;
    
    for (var question in quiz) {
      if (_userAnswers[question['id']] == question['correctAnswerIndex']) {
        correctAnswers++;
      }
    }
    
    final percentage = (correctAnswers / quiz.length * 100).round();
    final pointsEarned = (widget.lesson['pointsReward'] * percentage / 100).round();
    
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              percentage >= 70 ? Icons.emoji_events : Icons.celebration,
              size: 80,
              color: percentage >= 70 ? Colors.amber : subjectColor,
            ),
            const SizedBox(height: 24),
            const Text(
              'Quiz Complete!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'You scored $correctAnswers out of ${quiz.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: subjectColor,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Points Earned: $pointsEarned',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: subjectColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('Back to Lessons'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProgress() async {
    try {
      final user = await _authService.getCurrentUser();
      if (user == null) return;

      final quiz = widget.lesson['quiz'] as List;
      int correctAnswers = 0;
      
      for (var question in quiz) {
        if (_userAnswers[question['id']] == question['correctAnswerIndex']) {
          correctAnswers++;
        }
      }
      
      final percentage = (correctAnswers / quiz.length * 100).round();
      final pointsEarned = (widget.lesson['pointsReward'] * percentage / 100).round();
      
      // Save progress
      final progressBox = _db.progressBox;
      final progress = {
        'id': const Uuid().v4(),
        'studentId': user['id'],
        'lessonId': widget.lesson['id'],
        'startedAt': DateTime.now().toIso8601String(),
        'completedAt': DateTime.now().toIso8601String(),
        'progressPercent': 100,
        'quizScore': correctAnswers,
        'maxQuizScore': quiz.length,
        'timeSpentMinutes': widget.lesson['durationMinutes'],
        'isCompleted': true,
        'pointsEarned': pointsEarned,
        'quizAnswers': _userAnswers,
      };
      
      await progressBox.put(progress['id'], progress);
      
      // Add points to user
      await _authService.addPoints(user['id'], pointsEarned);
      
      // Update streak
      await _authService.updateStreak(user['id']);
      
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving progress: $e');
      }
    }
  }
}
