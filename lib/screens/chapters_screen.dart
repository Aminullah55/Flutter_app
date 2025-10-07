import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/app_store.dart';
import '../data/content.dart';
import '../models/content.dart';

class ChaptersScreen extends StatelessWidget {
  final String subjectId;

  const ChaptersScreen({Key? key, required this.subjectId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    // Get the subject
    final subject = subjects.firstWhere(
      (s) => s.id == subjectId,
      orElse: () => subjects.first,
    );
    
    // Generate 14 chapters for this subject
    final List<Chapter> generatedChapters = [];
    
    // Use existing chapters if available, otherwise create placeholder chapters
    for (int i = 0; i < 14; i++) {
      final chapterNumber = i + 1;
      final chapterId = '${subject.id}_ch$chapterNumber';
      
      // Try to find existing chapter
      final existingChapter = chapters.where((ch) => ch.subjectId == subjectId && ch.order == chapterNumber).toList();
      
      if (existingChapter.isNotEmpty) {
        generatedChapters.add(existingChapter.first);
      } else {
        // Create a placeholder chapter
        generatedChapters.add(
          Chapter(
            id: chapterId,
            subjectId: subjectId,
            title: 'Chapter $chapterNumber',
            description: 'Content coming soon',
            content: '# Chapter $chapterNumber\n\nThis content is coming soon.',
            estimatedReadTime: 5,
            order: chapterNumber,
          )
        );
      }
    }
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Text(
          subject.name,
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.add_circle_outline,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
            onPressed: () {
              context.push('/chapter-editor/${subject.id}/new');
            },
            tooltip: appStore.isEnglish ? 'Create New Chapter' : 'إنشاء فصل جديد',
          ),
        ],
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/chapter-editor/${subject.id}/new');
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Subject info
          Container(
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
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      IconData(
                        int.parse(subject.icon),
                        fontFamily: 'MaterialIcons',
                      ),
                      color: Theme.of(context).primaryColor,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subject.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subject.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDarkMode ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        appStore.isEnglish
                            ? '14 Chapters'
                            : '14 فصل',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDarkMode ? Colors.white70 : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Chapters section
          Text(
            appStore.isEnglish ? 'Chapters' : 'فصل ها',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          
          // Chapters list
          ...generatedChapters.map((chapter) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ChapterCard(
              chapter: chapter,
              onTap: () {
                context.push('/reader/${chapter.id}');
              },
            ),
          )),
        ],
      ),
    );
  }
}

class ChapterCard extends StatelessWidget {
  final Chapter chapter;
  final VoidCallback onTap;

  const ChapterCard({
    Key? key,
    required this.chapter,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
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
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${chapter.order}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chapter.title,
                    style: TextStyle(
                      fontSize: 16,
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
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                ),
                const SizedBox(height: 4),
                Text(
                  '${chapter.estimatedReadTime} min',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
              ],
            ),
            IconButton(
              icon: Icon(
                Icons.edit,
                color: isDarkMode ? Colors.white70 : Colors.black54,
                size: 20,
              ),
              onPressed: () {
                context.push('/chapter-editor/${chapter.subjectId}/${chapter.id}');
              },
              tooltip: appStore.isEnglish ? 'Edit Chapter' : 'تعديل الفصل',
            ),
          ],
        ),
      ),
    );
  }
}