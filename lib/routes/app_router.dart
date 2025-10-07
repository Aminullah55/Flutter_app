import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/welcome_screen.dart';
import '../screens/home_screen.dart';
import '../screens/bookmarks_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/years_screen.dart';
import '../screens/semesters_screen.dart';
import '../screens/subjects_screen.dart';
import '../screens/chapters_screen.dart';
import '../screens/reader_screen.dart';
import '../screens/search_screen.dart';
import '../screens/not_found_screen.dart';
import '../screens/chapter_editor_screen.dart';
import '../widgets/main_scaffold.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    initialLocation: '/welcome',
    navigatorKey: _rootNavigatorKey,
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      // Welcome screen
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      
      // Main app shell with bottom navigation
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          // Home tab
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          
          // Bookmarks tab
          GoRoute(
            path: '/bookmarks',
            builder: (context, state) => const BookmarksScreen(),
          ),
          
          // Settings tab
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      
      // Years screen
      GoRoute(
        path: '/years/:fieldId',
        builder: (context, state) => YearsScreen(
          fieldId: state.pathParameters['fieldId'] ?? '',
        ),
      ),
      
      // Semesters screen
      GoRoute(
        path: '/semesters/:yearId',
        builder: (context, state) => SemestersScreen(
          yearId: state.pathParameters['yearId'] ?? '',
        ),
      ),
      
      // Subjects screen
      GoRoute(
        path: '/subjects/:semesterId',
        builder: (context, state) => SubjectsScreen(
          semesterId: state.pathParameters['semesterId'] ?? '',
        ),
      ),
      
      // Chapters screen
      GoRoute(
        path: '/chapters/:subjectId',
        builder: (context, state) => ChaptersScreen(
          subjectId: state.pathParameters['subjectId'] ?? '',
        ),
      ),
      
      // Reader screen
      GoRoute(
        path: '/reader/:chapterId',
        builder: (context, state) => ReaderScreen(
          chapterId: state.pathParameters['chapterId'] ?? '',
        ),
      ),
      
      // Chapter Editor screen
      GoRoute(
        path: '/chapter-editor/:subjectId/:chapterId',
        builder: (context, state) => ChapterEditorScreen(
          subjectId: state.pathParameters['subjectId'] ?? '',
          chapterId: state.pathParameters['chapterId'],
        ),
      ),
      
      // Search screen
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
    ],
  );
}