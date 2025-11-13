import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final _authService = AuthService();
  final _db = DatabaseService();
  Map<String, dynamic>? _currentUser;
  List<Map<String, dynamic>> _completedLessons = [];

  @override
  void initState() {
    super.initState();
    _loadPortfolioData();
  }

  Future<void> _loadPortfolioData() async {
    final user = await _authService.getCurrentUser();
    if (user == null) return;

    final progressBox = _db.progressBox;
    final completedLessons = <Map<String, dynamic>>[];
    
    for (var key in progressBox.keys) {
      final progress = progressBox.get(key) as Map<dynamic, dynamic>;
      if (progress['studentId'] == user['id'] && progress['isCompleted'] == true) {
        completedLessons.add(Map<String, dynamic>.from(progress));
      }
    }

    setState(() {
      _currentUser = user;
      _completedLessons = completedLessons;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Overview
          _buildStatsCard(),
          
          const SizedBox(height: 24),
          
          // Badges Section
          const Text(
            'My Badges',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildBadgesSection(),
          
          const SizedBox(height: 24),
          
          // Completed Lessons
          const Text(
            'Completed Lessons',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _completedLessons.isEmpty
              ? _buildEmptyState()
              : _buildCompletedLessonsList(),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    final totalPoints = _currentUser?['totalPoints'] ?? 0;
    final streakDays = _currentUser?['streakDays'] ?? 0;
    final completedCount = _completedLessons.length;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem(Icons.emoji_events, '$totalPoints', 'Total Points'),
            _buildStatItem(Icons.local_fire_department, '$streakDays', 'Day Streak'),
            _buildStatItem(Icons.check_circle, '$completedCount', 'Completed'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Colors.blue),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildBadgesSection() {
    // Demo badges
    final demoBadges = [
      {'icon': Icons.school, 'name': 'First Steps', 'color': Colors.blue},
      {'icon': Icons.local_fire_department, 'name': '3-Day Streak', 'color': Colors.orange},
      {'icon': Icons.star, 'name': 'Century', 'color': Colors.amber},
    ];

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: demoBadges.length,
        itemBuilder: (context, index) {
          final badge = demoBadges[index];
          return _buildBadgeCard(badge);
        },
      ),
    );
  }

  Widget _buildBadgeCard(Map<String, dynamic> badge) {
    return Card(
      margin: const EdgeInsets.only(right: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              badge['icon'] as IconData,
              size: 40,
              color: badge['color'] as Color,
            ),
            const SizedBox(height: 8),
            Text(
              badge['name'] as String,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletedLessonsList() {
    return Column(
      children: _completedLessons.map((progress) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.check),
            ),
            title: Text('Lesson Completed'),
            subtitle: Text(
              'Completed on ${DateTime.parse(progress['completedAt']).toString().split(' ')[0]}',
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${progress['pointsEarned']}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Text('points', style: TextStyle(fontSize: 10)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEmptyState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Icon(Icons.workspace_premium_outlined, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No completed lessons yet',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              'Complete lessons to build your portfolio!',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
