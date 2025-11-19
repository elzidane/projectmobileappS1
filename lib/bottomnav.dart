import 'package:flutter/material.dart';
import 'package:playlistlagu/view/berita.dart';
import 'package:playlistlagu/view/home_screen.dart';
import 'package:playlistlagu/view/profil.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int currentindex = 0;
  final List<Widget> navbar = [HomeScreen(), Berita(), Profil()];
  void onTap(int index) {
    setState(() {
      currentindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navbar[currentindex],

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          fontFamily: 'poppins',
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontFamily: 'poppins',
        ),
        currentIndex: currentindex,
        onTap: onTap,
        backgroundColor: const Color.fromARGB(255, 30, 30, 30),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Berita'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
