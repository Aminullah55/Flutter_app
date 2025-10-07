import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/content.dart';
import '../providers/app_store.dart';
import '../data/content.dart';

class ContinueReadingCard extends StatelessWidget {
  final ReadingSession session;
  final VoidCallback onTap;

  const ContinueReadingCard({
    Key? key,
    required this.session,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    // Find the chapter from the session
    final chapter = chapters.firstWhere(
      (ch) => ch.id == session.chapterId,
      orElse: () => chapters.first,
    );
    
    // Find the subject for this chapter
    final subject = subjects.firstWhere(
      (sub) => sub.id == chapter.subjectId,
      orElse: () => subjects.first,
    );
    
    // Get user progress for this chapter
    final userProgress = appStore.userProgress.firstWhere(
      (progress) => progress.chapterId == session.chapterId,
      orElse: () => UserProgress(
        chapterId: session.chapterId,
        progress: 0.0,
        completed: false,
        lastReadAt: DateTime.now(),
        bookmarked: false,
      ),
    );
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  _getIconData(subject.icon),
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 8),
                Text(
                  subject.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
                const Spacer(),
                Text(
                  '${userProgress.progress.toInt()}%',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              chapter.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              chapter.description,
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: userProgress.progress / 100.0,
              backgroundColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  appStore.isEnglish ? 'Continue reading' : 'ادامه مطالعه',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: Theme.of(context).primaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'calculator':
        return Icons.calculate;
      case 'code':
        return Icons.code;
      case 'network':
        return Icons.wifi_tethering;
      case 'book-open':
        return Icons.menu_book;
      default:
        return Icons.school;
    }
  }
}