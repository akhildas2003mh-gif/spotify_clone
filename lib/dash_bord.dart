import 'package:flutter/material.dart';
import 'package:spotify_clone/create.dart';
import 'package:spotify_clone/home.dart';
import 'package:spotify_clone/my_search.dart';
import 'package:spotify_clone/premium.dart';
 
import 'package:spotify_clone/your_library.dart';

class MyDashbord extends StatefulWidget {
  const MyDashbord({super.key});

  @override
  State<MyDashbord> createState() => _MyDashbordState();
}

class _MyDashbordState extends State<MyDashbord> {
  List<Widget> pages = [Home(), MySearch(), YourLibrary(), Premium(), Create()];

  int current_index = 0;
  PageController _pageController = PageController();

  void navigatetopage(int index) {
    _pageController.animateToPage(
      index,
      duration: Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor:Color(0xff121212),
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          navigatetopage(index);
          setState(() {
            current_index = index;
          });
        },
        itemCount: pages.length,
        itemBuilder: (BuildContext context, int index) {
          return pages[current_index];
        },
      ),

      bottomNavigationBar: BottomNavigationBar(selectedItemColor: Colors.white,unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(fontWeight: .w700, color: Colors.white),
        unselectedLabelStyle: TextStyle(fontWeight: .w300, color: Colors.white70),backgroundColor: Colors.transparent,

        onTap: (index) {
          setState(() {
            current_index = index;
          });
          navigatetopage(index);
        },
        currentIndex: current_index,

        type: .fixed,
        items: [
          BottomNavigationBarItem(
            icon: current_index == 0
                ? Icon(Icons.home_filled)
                : Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: current_index == 1
                ? Icon(Icons.search)
                : Icon(Icons.search_rounded),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: current_index == 2
                ? Icon(Icons.my_library_music_sharp)
                : Icon(Icons.library_music),
            label: "Your Library",
          ),
          BottomNavigationBarItem(
            icon: current_index == 3
                ? Icon(Icons.workspace_premium_outlined)
                : Icon(Icons.workspace_premium_outlined),
            label: "Premium",
          ),
           BottomNavigationBarItem(
            icon: current_index == 4
                ? Icon(Icons.add)
                : Icon(Icons.add),
            label: "Create",
          ),
        ],
      ),
    );
  }
}
