import 'package:flutter/material.dart';
import '../../data/repositories/book_repository.dart';
import 'discover_screen.dart';
import 'admin_screen.dart';
import 'favorites_screen.dart';
import '../widgets/common/bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final BookRepository _bookRepository = BookRepository();
  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      DiscoverScreen(bookRepository: _bookRepository),
      AdminScreen(bookRepository: _bookRepository),
      FavoritesScreen(bookRepository: _bookRepository),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}