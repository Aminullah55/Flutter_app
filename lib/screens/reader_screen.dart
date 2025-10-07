import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import '../providers/app_store.dart';
import '../data/content.dart';

class ReaderScreen extends StatefulWidget {
  final String chapterId;

  const ReaderScreen({Key? key, required this.chapterId}) : super(key: key);

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late ScrollController _scrollController;
  bool _showAppBar = true;
  double _lastScrollPosition = 0;
  
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    
    // Start a reading session when opening the reader
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appStore = Provider.of<AppStore>(context, listen: false);
      appStore.startReadingSession(widget.chapterId);
    });
  }
  
  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }
  
  void _scrollListener() {
    // Hide/show app bar based on scroll direction
    if (_scrollController.position.pixels > _lastScrollPosition + 20 && _showAppBar) {
      setState(() {
        _showAppBar = false;
      });
    } else if (_scrollController.position.pixels < _lastScrollPosition - 20 && !_showAppBar) {
      setState(() {
        _showAppBar = true;
      });
    }
    
    // Update last scroll position
    _lastScrollPosition = _scrollController.position.pixels;
    
    // Update reading progress
    if (_scrollController.position.hasContentDimensions) {
      final progress = _scrollController.offset / _scrollController.position.maxScrollExtent;
      final appStore = Provider.of<AppStore>(context, listen: false);
      appStore.updateReadingProgress(widget.chapterId, progress.clamp(0.0, 1.0));
    }
  }

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    // Get the chapter
    final chapter = chapters.firstWhere(
      (ch) => ch.id == widget.chapterId,
      orElse: () => chapters.first,
    );
    
    // Get the subject
    final subject = subjects.firstWhere(
      (sub) => sub.id == chapter.subjectId,
      orElse: () => subjects.first,
    );
    
    // Check if chapter is bookmarked
    final isBookmarked = appStore.bookmarks.contains(widget.chapterId);
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: _showAppBar ? AppBar(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subject.name,
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
            ),
            Text(
              chapter.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ],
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
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: isBookmarked
                  ? Theme.of(context).primaryColor
                  : (isDarkMode ? Colors.white : Colors.black),
            ),
            onPressed: () => appStore.toggleBookmark(widget.chapterId),
          ),
        ],
        elevation: 0,
      ) : null,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Markdown(
            controller: _scrollController,
            data: chapter.content,
            styleSheet: MarkdownStyleSheet(
              h1: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              h2: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              h3: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              p: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              strong: TextStyle(
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              em: TextStyle(
                fontStyle: FontStyle.italic,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              blockquote: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
              blockquoteDecoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[900] : Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
              blockquotePadding: const EdgeInsets.all(16),
              codeblockDecoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[900] : Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
              codeblockPadding: const EdgeInsets.all(16),
              code: TextStyle(
                fontFamily: 'monospace',
                backgroundColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              horizontalRuleDecoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 1,
                    color: isDarkMode ? Colors.white24 : Colors.black12,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}