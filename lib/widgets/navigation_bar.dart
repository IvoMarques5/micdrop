import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../screens/home_page.dart';
import '../screens/search_page.dart';
import '../screens/messages_page.dart';
import '../screens/profile_page.dart';

//navegação principal
class MainNavigation extends StatelessWidget {
  const MainNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();

    final pages = [
      HomePage(),
      SearchPage(),
      MessagesPage(),
      ProfilePage(),
    ];


    return Scaffold(
      body: pages[appState.currentPage],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: appState.currentPage,
        onTap: (index) => appState.setPage(index),
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search, size: 30), label: 'Pesquisa'),
        BottomNavigationBarItem(icon: Icon(Icons.message, size: 30), label: 'Mensagens'),
        BottomNavigationBarItem(icon: Icon(Icons.person, size: 30), label: 'Perfil'),
        ],
      ),
    );
  }
}
