import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:best_app/Screens/public_area/profile_page.dart';
import 'package:best_app/Screens/public_area/search_page.dart';

import 'package:flutter/material.dart';

//import '../PrivatePages/schedulePage.dart';
import '../private_area/schedule_page.dart';
import 'home_page.dart';
import 'widgets/drawer_extention.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1;
  int _bottomNavIndex = 2;
  bool _isHomeSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('yolo'),
          automaticallyImplyLeading: _selectedIndex == 1),
      drawer: const DrawerExtension(),
      body: getSelectedWidget(),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: [
          Icons.map,
          Icons.search,
          _isHomeSelected ? Icons.qr_code : Icons.home,
          Icons.favorite,
          Icons.person,
        ],
        activeIndex: _bottomNavIndex,
        gapLocation: GapLocation.none,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
            _isHomeSelected = _bottomNavIndex == 2;
          });
          _onItemTapped(_bottomNavIndex);
        },
        notchSmoothness: NotchSmoothness.verySmoothEdge,
        leftCornerRadius: 10,
        rightCornerRadius: 10,
        activeColor: Colors.blue,
        inactiveColor: Colors.grey,
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget getSelectedWidget() {
    var options = _widgetOptions();
    if (_selectedIndex != null && _selectedIndex! < options.length) {
      return options[_selectedIndex!];
    } else {
      // You can return some placeholder widget here when _selectedIndex is out of range
      return Text('Selected index out of range! ${options.length}');
    }
  }
}

List<Widget> _widgetOptions() => [
      //NewsFeedPage(), //futuramente as news
      //SearchUsersPage(user: _currentUser),
      //ListUsersPage(user: _currentUser),
      /*ModifyAttributesPage(
        user: _currentUser,
        onUserUpdate: (updatedUser) {
          setState(() {
            _currentUser = updatedUser;
          });
        },
      ),*/
      const SearchPage(),
      const HomePage(),
      //ChangePasswordPage(),
      //RemoveAccountPage(),
      //ChatPage(user: _currentUser),
      //ContactsPage(),
      //SettingsPage(),
      //SchedulePage(), //estudante
      //MapPage(username: _currentUser.username),
      const TableEventsExample(), //diretor
      const ProfilePage(),
    ];
