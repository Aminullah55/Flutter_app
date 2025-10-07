import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/app_store.dart';
import '../data/content.dart';
import '../models/content.dart';
import '../widgets/search_result_item.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<Chapter> _searchResults = [];
  bool _isSearching = false;
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  void _performSearch(String query) {
    if (query.isEmpty) {
      if (!mounted) return;
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }
    
    if (!mounted) return;
    setState(() {
      _isSearching = true;
    });
    
    // Simulate search delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return; // Add this check to prevent setState after dispose
      
      final results = chapters.where((chapter) {
        final titleMatch = chapter.title.toLowerCase().contains(query.toLowerCase());
        final descriptionMatch = chapter.description.toLowerCase().contains(query.toLowerCase());
        final contentMatch = chapter.content.toLowerCase().contains(query.toLowerCase());
        return titleMatch || descriptionMatch || contentMatch;
      }).toList();
      
      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: appStore.isEnglish ? 'Search...' : 'جستجو...',
            hintStyle: TextStyle(
              color: isDarkMode ? Colors.white54 : Colors.black45,
            ),
            border: InputBorder.none,
          ),
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontSize: 16,
          ),
          onChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
            _performSearch(value);
          },
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          onPressed: () => context.pop(),
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: Icon(
                Icons.clear,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = '';
                  _searchResults = [];
                });
              },
            ),
        ],
        elevation: 0,
      ),
      body: _buildBody(appStore, isDarkMode),
    );
  }
  
  Widget _buildBody(AppStore appStore, bool isDarkMode) {
    if (_searchQuery.isEmpty) {
      return _buildEmptyState(appStore, isDarkMode);
    }
    
    if (_isSearching) {
      return const Center(child: CircularProgressIndicator());
    }
    
    if (_searchResults.isEmpty) {
      return _buildNoResultsState(appStore, isDarkMode);
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final chapter = _searchResults[index];
        final subject = subjects.firstWhere(
          (sub) => sub.id == chapter.subjectId,
          orElse: () => subjects.first,
        );
        
        return SearchResultItem(
          chapter: chapter,
          subject: subject,
          searchQuery: _searchQuery,
          onTap: () => context.push('/reader/${chapter.id}'),
        );
      },
    );
  }
  
  Widget _buildEmptyState(AppStore appStore, bool isDarkMode) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 64,
            color: isDarkMode ? Colors.white30 : Colors.black26,
          ),
          const SizedBox(height: 16),
          Text(
            appStore.isEnglish ? 'Search for content' : 'جستجوی محتوا',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            appStore.isEnglish
                ? 'Type to search for chapters, topics, or keywords'
                : 'برای جستجوی فصل‌ها، موضوعات یا کلمات کلیدی تایپ کنید',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildNoResultsState(AppStore appStore, bool isDarkMode) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: isDarkMode ? Colors.white30 : Colors.black26,
          ),
          const SizedBox(height: 16),
          Text(
            appStore.isEnglish ? 'No results found' : 'نتیجه‌ای یافت نشد',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            appStore.isEnglish
                ? 'Try different keywords or check spelling'
                : 'کلمات کلیدی دیگری را امتحان کنید یا املای کلمات را بررسی کنید',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}