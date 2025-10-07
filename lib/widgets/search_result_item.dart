import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/content.dart';
import '../providers/app_store.dart';

class SearchResultItem extends StatelessWidget {
  final Chapter chapter;
  final Subject subject;
  final String searchQuery;
  final VoidCallback onTap;

  const SearchResultItem({
    Key? key,
    required this.chapter,
    required this.subject,
    required this.searchQuery,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    // Find a snippet of content that contains the search query
    final snippet = _findSnippet(chapter.content, searchQuery);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Subject name
                Row(
                  children: [
                    Icon(
                      _getIconData(subject.icon),
                      size: 16,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      subject.name,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Chapter title
                Text(
                  chapter.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                
                // Chapter description
                Text(
                  chapter.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
                
                // Content snippet if available
                if (snippet.isNotEmpty) ...[  
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '"$snippet"',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: isDarkMode ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _findSnippet(String content, String query) {
    if (query.isEmpty) return '';
    
    final lowerContent = content.toLowerCase();
    final lowerQuery = query.toLowerCase();
    
    final index = lowerContent.indexOf(lowerQuery);
    if (index == -1) return '';
    
    // Get some context around the match
    int start = index - 40;
    int end = index + query.length + 40;
    
    // Make sure we don't go out of bounds
    start = start < 0 ? 0 : start;
    end = end > content.length ? content.length : end;
    
    // Try to start and end at word boundaries
    while (start > 0 && content[start] != ' ' && content[start] != '\n') {
      start--;
    }
    
    while (end < content.length - 1 && content[end] != ' ' && content[end] != '\n') {
      end++;
    }
    
    return content.substring(start, end).trim();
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