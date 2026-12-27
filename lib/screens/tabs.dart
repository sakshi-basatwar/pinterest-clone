import 'package:flutter/material.dart';
import 'package:pinterest/screens/create.dart';
import 'package:pinterest/screens/homepage.dart' show HomePage;
import 'package:pinterest/screens/inbox.dart';
import 'package:pinterest/screens/account.dart';
import 'package:pinterest/screens/search.dart';



class Tabs extends StatefulWidget {
  

  @override
  State<Tabs> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<Tabs> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const HomePage(),
      const SearchScreen(),
      const CreateScreen(),
      const InboxScreen(),
      const SavedScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.plus_one),
            label: "Create",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inbox),
            label: "inbox",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_outlined),
            label: "Saved",
          ),
        ],
      ),
    );
  }
}