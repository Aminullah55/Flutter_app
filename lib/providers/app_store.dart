import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/content.dart';
import '../data/content.dart';

class AppStore extends ChangeNotifier {
  List<UserProgress> _userProgress = [];
  List<ReadingSession> _readingSessions = [];
  List<String> _bookmarkedChapters = [];
  double _fontSize = 16.0;
  bool _isDarkMode = false;
  bool _hasCompletedOnboarding = false;
  bool _isEnglish = false;
  bool _isRtl = true;
  String _language = 'fa'; // Default language is Persian

  // Getters
  List<UserProgress> get userProgress => _userProgress;
  List<ReadingSession> get readingSessions => _readingSessions;
  List<String> get bookmarkedChapters => _bookmarkedChapters;
  List<String> get bookmarks => _bookmarkedChapters; // Alias for bookmarkedChapters
  double get fontSize => _fontSize;
  bool get isDarkMode => _isDarkMode;
  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  bool get isEnglish => _isEnglish;
  bool get isRtl => _isRtl;
  String get language => _language;
  
  // Get the current reading session (most recent)
  ReadingSession? get currentReadingSession => _readingSessions.isNotEmpty ? _readingSessions.first : null;

  AppStore() {
    _loadStoredData();
  }

  Future<void> _loadStoredData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Load user progress
      final progressString = prefs.getString('userProgress');
      if (progressString != null) {
        final List<dynamic> progressJson = jsonDecode(progressString);
        _userProgress = progressJson.map((json) => UserProgress.fromJson(json)).toList();
      }
      
      // Load reading sessions
      final sessionsString = prefs.getString('readingSessions');
      if (sessionsString != null) {
        final List<dynamic> sessionsJson = jsonDecode(sessionsString);
        _readingSessions = sessionsJson.map((json) => ReadingSession.fromJson(json)).toList();
      }
      
      // Load bookmarks
      final bookmarksString = prefs.getString('bookmarkedChapters');
      if (bookmarksString != null) {
        final List<dynamic> bookmarksJson = jsonDecode(bookmarksString);
        _bookmarkedChapters = bookmarksJson.cast<String>();
      }
      
      // Load language settings
      _language = prefs.getString('language') ?? 'fa';
      _isEnglish = _language == 'en';
      _isRtl = _language == 'fa';
      
      // Load font size
      _fontSize = prefs.getDouble('fontSize') ?? 16.0;
      
      // Load theme
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      
      // Load onboarding status
      _hasCompletedOnboarding = prefs.getBool('hasCompletedOnboarding') ?? false;
      
      notifyListeners();
    } catch (error) {
      debugPrint('Error loading stored data: $error');
    }
  }

  Future<void> updateProgress(String chapterId, double progress, {bool completed = false}) async {
    final existingIndex = _userProgress.indexWhere((p) => p.chapterId == chapterId);
    final updatedProgress = UserProgress(
      chapterId: chapterId,
      progress: progress,
      completed: completed,
      lastReadAt: DateTime.now(),
      bookmarked: existingIndex >= 0 ? _userProgress[existingIndex].bookmarked : false,
    );

    if (existingIndex >= 0) {
      _userProgress[existingIndex] = updatedProgress;
    } else {
      _userProgress.add(updatedProgress);
    }

    await _saveUserProgress();
    notifyListeners();
  }

  Future<void> addReadingSession(ReadingSession session) async {
    _readingSessions = [session, ..._readingSessions.take(9).toList()];
    await _saveReadingSessions();
    notifyListeners();
  }

  Future<void> toggleBookmark(String chapterId) async {
    final isBookmarked = _bookmarkedChapters.contains(chapterId);
    
    if (isBookmarked) {
      _bookmarkedChapters.removeWhere((id) => id == chapterId);
    } else {
      _bookmarkedChapters.add(chapterId);
    }

    await _saveBookmarks();
    
    // Update progress to reflect bookmark change
    final progressIndex = _userProgress.indexWhere((p) => p.chapterId == chapterId);
    if (progressIndex >= 0) {
      _userProgress[progressIndex] = _userProgress[progressIndex].copyWith(
        bookmarked: !isBookmarked,
      );
      await _saveUserProgress();
    }
    
    notifyListeners();
  }

  Future<void> updateFontSize(double size) async {
    _fontSize = size;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('fontSize', size);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }
  
  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    notifyListeners();
  }
  
  Future<void> toggleLanguage() async {
    _isEnglish = !_isEnglish;
    _isRtl = !_isEnglish; // RTL for Persian, LTR for English
    _language = _isEnglish ? 'en' : 'fa';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isEnglish', _isEnglish);
    await prefs.setBool('isRtl', _isRtl);
    await prefs.setString('language', _language);
    notifyListeners();
  }
  
  Future<void> setLanguage(String lang) async {
    if (lang != _language) {
      _language = lang;
      _isEnglish = lang == 'en';
      _isRtl = lang == 'fa';
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language', lang);
      await prefs.setBool('isEnglish', _isEnglish);
      await prefs.setBool('isRtl', _isRtl);
      notifyListeners();
    }
  }

  Future<void> completeOnboarding() async {
    _hasCompletedOnboarding = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasCompletedOnboarding', true);
    notifyListeners();
  }
  
  Future<void> setOnboarded(bool value) async {
    _hasCompletedOnboarding = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasCompletedOnboarding', value);
    notifyListeners();
  }

  ReadingSession? getLastReadingSession() {
    return _readingSessions.isNotEmpty ? _readingSessions.first : null;
  }

  // Save methods
  Future<void> _saveUserProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(_userProgress.map((p) => p.toJson()).toList());
    await prefs.setString('userProgress', jsonString);
  }

  Future<void> _saveReadingSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(_readingSessions.map((s) => s.toJson()).toList());
    await prefs.setString('readingSessions', jsonString);
  }

  Future<void> _saveBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(_bookmarkedChapters);
    await prefs.setString('bookmarkedChapters', jsonString);
  }
  
  Future<void> updateReadingProgress(String chapterId, double progress) async {
    await updateProgress(chapterId, progress);
  }
  
  Future<void> startReadingSession(String chapterId) async {
    // Find chapter details to create a ReadingSession object
    final chapter = chapters.firstWhere((ch) => ch.id == chapterId, orElse: () => chapters.first);
    final subject = subjects.firstWhere((sub) => sub.id == chapter.subjectId, orElse: () => subjects.first);
    final semester = semesters.firstWhere((s) => s.id == subject.semesterId, orElse: () => semesters.first);
    final year = years.firstWhere((y) => y.id == semester.yearId, orElse: () => years.first);
    final field = fields.firstWhere((f) => f.id == year.fieldId, orElse: () => fields.first);

    final session = ReadingSession(
      chapterId: chapterId,
      fieldId: field.id,
      yearNumber: year.number,
      semesterNumber: semester.number,
      chapterTitle: chapter.title,
      lastReadAt: DateTime.now(),
    );
    addReadingSession(session);
  }
}