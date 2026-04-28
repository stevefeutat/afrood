
import 'package:afrood/models/user.dart';
import 'package:afrood/screens/overview_screen.dart';
import 'package:afrood/screens/profile_screen.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<StatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final options = [
    const OverviewScreen(),
    const Text('Offer'),
    const Text('Search'),
    const Text('Message'),
    ProfileScreen(user: users[0],)
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       /* appBar: AppBar(
        leading:
            Image.asset('lib/assets/pics/logo-no-background.png',
             fit: BoxFit.cover
            ),
        title: Text(
          'Communiwerk',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ), */ 
      body: Center(
        child: options.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(1000, 21, 115, 125),
            icon: Icon(
              Icons.home,
              color: Colors.white,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(1000, 21, 115, 125),
            icon: Icon(
              Icons.add_circle,
              color: Colors.white,
            ),
            label: 'Offer',
          ),
          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(1000, 21, 115, 125),
            icon: Icon(
              Icons.search,
              color: Colors.white,
            ),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            backgroundColor: Color.fromARGB(1000, 21, 115, 125),
            icon: Icon(
              Icons.chat_bubble,
              color: Colors.white,
            ),
            label: 'Post',
          ),
          BottomNavigationBarItem(
            backgroundColor:  Color.fromARGB(1000, 21, 115, 125),
            icon: Icon(
              Icons.portrait,
              color: Colors.white,
            ),
            label: 'Profil',
          ),
        ],
        selectedItemColor: Theme.of(context).colorScheme.secondary,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
