import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../providers/app_store.dart';

class MainScaffold extends StatefulWidget {
  final Widget child;

  const MainScaffold({Key? key, required this.child}) : super(key: key);

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateIndexFromLocation(GoRouterState.of(context).matchedLocation);
  }

  void _updateIndexFromLocation(String location) {
    setState(() {
      if (location.startsWith('/home')) {
        _currentIndex = 0;
      } else if (location.startsWith('/bookmarks')) {
        _currentIndex = 1;
      } else if (location.startsWith('/settings')) {
        _currentIndex = 2;
      }
    });
  }

  void _onItemTapped(int index) {
    if (_currentIndex == index) return;
    
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/bookmarks');
        break;
      case 2:
        context.go('/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appStore = Provider.of<AppStore>(context);
    final isDarkMode = appStore.isDarkMode;
    
    return Directionality(
      textDirection: appStore.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: widget.child,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onItemTapped,
          backgroundColor: isDarkMode ? Colors.black : Colors.white,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: isDarkMode ? Colors.white60 : Colors.black54,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: appStore.isEnglish ? 'Home' : 'خانه',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border),
              activeIcon: Icon(Icons.bookmark),
              label: appStore.isEnglish ? 'Bookmarks' : 'نشانی‌ها',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: appStore.isEnglish ? 'Settings' : 'تنظیمات',
            ),
          ],
        ),
      ),
    );
  }
}