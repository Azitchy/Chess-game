import 'package:flutter/material.dart';
import '../utils/theme.dart';

class AcademyScreen extends StatefulWidget {
  const AcademyScreen({super.key});

  @override
  State<AcademyScreen> createState() => _AcademyScreenState();
}

class _AcademyScreenState extends State<AcademyScreen> {
  int _selectedCategoryIndex = 0;

  // Categories of lessons
  final List<Map<String, dynamic>> _categories = [
    {
      'title': 'Basics',
      'icon': Icons.school,
      'color': Colors.blue,
      'description': 'Learn the fundamentals of chess',
    },
    {
      'title': 'Openings',
      'icon': Icons.play_arrow,
      'color': Colors.green,
      'description': 'Master the beginning of the game',
    },
    {
      'title': 'Tactics',
      'icon': Icons.flash_on,
      'color': Colors.orange,
      'description': 'Improve your tactical vision',
    },
    {
      'title': 'Endgames',
      'icon': Icons.flag,
      'color': Colors.red,
      'description': 'Perfect your endgame technique',
    },
    {
      'title': 'Strategy',
      'icon': Icons.psychology,
      'color': Colors.purple,
      'description': 'Develop your strategic thinking',
    },
  ];

  // Lessons for each category
  final Map<String, List<Map<String, dynamic>>> _lessons = {
    'Basics': [
      {
        'title': 'How Pieces Move',
        'difficulty': 'Beginner',
        'duration': '10 min',
        'completed': true,
      },
      {
        'title': 'Check and Checkmate',
        'difficulty': 'Beginner',
        'duration': '15 min',
        'completed': true,
      },
      {
        'title': 'Special Moves',
        'difficulty': 'Beginner',
        'duration': '12 min',
        'completed': false,
      },
      {
        'title': 'Basic Principles',
        'difficulty': 'Beginner',
        'duration': '20 min',
        'completed': false,
      },
    ],
    'Openings': [
      {
        'title': 'Opening Principles',
        'difficulty': 'Beginner',
        'duration': '15 min',
        'completed': false,
      },
      {
        'title': 'Italian Game',
        'difficulty': 'Intermediate',
        'duration': '25 min',
        'completed': false,
      },
      {
        'title': 'Sicilian Defense',
        'difficulty': 'Advanced',
        'duration': '30 min',
        'completed': false,
      },
      {
        'title': 'Queen\'s Gambit',
        'difficulty': 'Intermediate',
        'duration': '25 min',
        'completed': false,
      },
    ],
    'Tactics': [
      {
        'title': 'Pins and Skewers',
        'difficulty': 'Intermediate',
        'duration': '20 min',
        'completed': false,
      },
      {
        'title': 'Forks',
        'difficulty': 'Intermediate',
        'duration': '15 min',
        'completed': false,
      },
      {
        'title': 'Discovered Attacks',
        'difficulty': 'Advanced',
        'duration': '25 min',
        'completed': false,
      },
      {
        'title': 'Sacrifices',
        'difficulty': 'Advanced',
        'duration': '30 min',
        'completed': false,
      },
    ],
    'Endgames': [
      {
        'title': 'King and Pawn',
        'difficulty': 'Intermediate',
        'duration': '20 min',
        'completed': false,
      },
      {
        'title': 'Rook Endgames',
        'difficulty': 'Advanced',
        'duration': '30 min',
        'completed': false,
      },
      {
        'title': 'Queen vs Pawn',
        'difficulty': 'Intermediate',
        'duration': '25 min',
        'completed': false,
      },
      {
        'title': 'Opposition',
        'difficulty': 'Advanced',
        'duration': '20 min',
        'completed': false,
      },
    ],
    'Strategy': [
      {
        'title': 'Pawn Structure',
        'difficulty': 'Intermediate',
        'duration': '25 min',
        'completed': false,
      },
      {
        'title': 'Piece Coordination',
        'difficulty': 'Advanced',
        'duration': '30 min',
        'completed': false,
      },
      {
        'title': 'Attacking the King',
        'difficulty': 'Advanced',
        'duration': '35 min',
        'completed': false,
      },
      {
        'title': 'Positional Sacrifices',
        'difficulty': 'Expert',
        'duration': '40 min',
        'completed': false,
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final selectedCategory = _categories[_selectedCategoryIndex];
    final categoryLessons = _lessons[selectedCategory['title']] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chess Academy'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryColor, AppTheme.accentColor],
          ),
        ),
        child: Column(
          children: [
            // Categories
            Container(
              height: 120,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = index == _selectedCategoryIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategoryIndex = index;
                      });
                    },
                    child: Container(
                      width: 100,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? category['color'].withOpacity(0.3)
                            : Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? category['color']
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            category['icon'],
                            color: isSelected
                                ? category['color']
                                : Colors.white,
                            size: 32,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            category['title'],
                            style: TextStyle(
                              color: isSelected
                                  ? category['color']
                                  : Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Category description
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                selectedCategory['description'],
                style: const TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),

            // Lessons
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: categoryLessons.length,
                itemBuilder: (context, index) {
                  final lesson = categoryLessons[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    color: Colors.white.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      onTap: () {
                        _showLessonDialog(lesson);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            // Completion indicator
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: lesson['completed']
                                    ? Colors.green
                                    : Colors.transparent,
                                border: Border.all(
                                  color: lesson['completed']
                                      ? Colors.green
                                      : Colors.white.withOpacity(0.5),
                                  width: 2,
                                ),
                              ),
                              child: lesson['completed']
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 16,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 16),

                            // Lesson info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lesson['title'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      _buildLessonTag(
                                        lesson['difficulty'],
                                        _getDifficultyColor(
                                          lesson['difficulty'],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      _buildLessonTag(
                                        lesson['duration'],
                                        Colors.blue,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Arrow
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.5), width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return Colors.green;
      case 'Intermediate':
        return Colors.orange;
      case 'Advanced':
        return Colors.red;
      case 'Expert':
        return Colors.purple;
      default:
        return Colors.blue;
    }
  }

  void _showLessonDialog(Map<String, dynamic> lesson) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.accentColor,
        title: Text(
          lesson['title'],
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildLessonTag(
                  lesson['difficulty'],
                  _getDifficultyColor(lesson['difficulty']),
                ),
                const SizedBox(width: 8),
                _buildLessonTag(lesson['duration'], Colors.blue),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'This lesson is coming soon!',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.info, color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'In the full version, this would contain interactive lessons with diagrams, videos, and practice exercises.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontStyle: FontStyle.italic,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              // Mark as completed
              setState(() {
                lesson['completed'] = true;
              });

              // Show completion message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${lesson['title']} marked as completed!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text(
              'Mark as Completed',
              style: TextStyle(color: AppTheme.secondaryColor),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: AppTheme.secondaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
