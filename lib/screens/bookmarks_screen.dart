import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/app_store.dart';
import '../data/content.dart';
import '../widgets/bookmark_item.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    final bookmarks = appStore.bookmarks;
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Text(
          appStore.isEnglish ? 'Bookmarks' : 'نشانی‌ها',
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),
      body: bookmarks.isEmpty
          ? _buildEmptyState(context, appStore)
          : _buildBookmarksList(context, appStore, bookmarks),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppStore appStore) {
    final isDarkMode = appStore.isDarkMode;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border,
            size: 64,
            color: isDarkMode ? Colors.white30 : Colors.black26,
          ),
          const SizedBox(height: 16),
          Text(
            appStore.isEnglish ? 'No bookmarks yet' : 'هنوز نشانی ذخیره نشده است',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            appStore.isEnglish
                ? 'Your saved chapters will appear here'
                : 'فصل‌های ذخیره شده شما اینجا نمایش داده می‌شوند',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go('/home'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              appStore.isEnglish ? 'Browse Content' : 'مرور محتوا',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookmarksList(BuildContext context, AppStore appStore, List<String> bookmarks) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookmarks.length,
      itemBuilder: (context, index) {
        final chapterId = bookmarks[index];
        final chapter = chapters.firstWhere(
          (ch) => ch.id == chapterId,
          orElse: () => chapters.first,
        );
        
        final subject = subjects.firstWhere(
          (sub) => sub.id == chapter.subjectId,
          orElse: () => subjects.first,
        );
        
        return BookmarkItem(
          chapter: chapter,
          subject: subject,
          onTap: () => context.push('/reader/$chapterId'),
          onRemove: () => appStore.toggleBookmark(chapterId),
        );
      },
    );
  }
}