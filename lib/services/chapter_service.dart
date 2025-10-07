import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/content.dart';
import '../data/content.dart' as app_data;

class ChapterService {
  static const String _chaptersKey = 'user_chapters';
  
  // Get all chapters (combining predefined and user-created)
  Future<List<Chapter>> getAllChapters() async {
    final userChapters = await _getUserChapters();
    
    // Combine predefined chapters with user-created ones
    // User chapters will override predefined ones with the same ID
    final Map<String, Chapter> chaptersMap = {};
    
    // Add predefined chapters
    for (final chapter in app_data.chapters) {
      chaptersMap[chapter.id] = chapter;
    }
    
    // Override/add user chapters
    for (final chapter in userChapters) {
      chaptersMap[chapter.id] = chapter;
    }
    
    return chaptersMap.values.toList();
  }
  
  // Get chapters for a specific subject
  Future<List<Chapter>> getChaptersBySubject(String subjectId) async {
    final allChapters = await getAllChapters();
    return allChapters.where((chapter) => chapter.subjectId == subjectId).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }
  
  // Save a chapter (new or updated)
  Future<void> saveChapter(Chapter chapter) async {
    final userChapters = await _getUserChapters();
    
    // Find if chapter already exists
    final existingIndex = userChapters.indexWhere((ch) => ch.id == chapter.id);
    
    if (existingIndex >= 0) {
      // Update existing chapter
      userChapters[existingIndex] = chapter;
    } else {
      // Add new chapter
      userChapters.add(chapter);
    }
    
    // Save updated list
    await _saveUserChapters(userChapters);
    
    // Update the in-memory chapters list
    _updateInMemoryChapters(chapter);
  }
  
  // Delete a chapter
  Future<void> deleteChapter(String chapterId) async {
    final userChapters = await _getUserChapters();
    userChapters.removeWhere((ch) => ch.id == chapterId);
    await _saveUserChapters(userChapters);
    
    // Remove from in-memory list if it exists there
    app_data.chapters.removeWhere((ch) => ch.id == chapterId);
  }
  
  // Private method to get user-created chapters from SharedPreferences
  Future<List<Chapter>> _getUserChapters() async {
    final prefs = await SharedPreferences.getInstance();
    final chaptersJson = prefs.getStringList(_chaptersKey) ?? [];
    
    return chaptersJson
        .map((json) => Chapter.fromJson(jsonDecode(json)))
        .toList();
  }
  
  // Private method to save user-created chapters to SharedPreferences
  Future<void> _saveUserChapters(List<Chapter> chapters) async {
    final prefs = await SharedPreferences.getInstance();
    final chaptersJson = chapters
        .map((chapter) => jsonEncode(chapter.toJson()))
        .toList();
    
    await prefs.setStringList(_chaptersKey, chaptersJson);
  }
  
  // Update the in-memory chapters list for immediate access
  void _updateInMemoryChapters(Chapter chapter) {
    // Find if chapter already exists in memory
    final existingIndex = app_data.chapters.indexWhere((ch) => ch.id == chapter.id);
    
    if (existingIndex >= 0) {
      // Update existing chapter
      app_data.chapters[existingIndex] = chapter;
    } else {
      // Add new chapter
      app_data.chapters.add(chapter);
    }
  }
}