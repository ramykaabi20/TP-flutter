import 'package:flutter/material.dart';
import '../Screens/HomeScreen/home_screen.dart';
import '../Screens/LibraryScreen/library_screen.dart';
import '../Screens/BasketScreen/basket_screen.dart';

class BottomNavBar extends StatefulWidget {
  final VoidCallback? toggleTheme;

  const BottomNavBar({super.key, this.toggleTheme});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  var mCurrentIndex = 0; //indice des clics pour changer le path de la page en fonction de l'indice.

  List<Widget> get pages => [
        HomeScreen(toggleTheme: widget.toggleTheme),
        LibraryScreen(toggleTheme: widget.toggleTheme),
        BasketScreen(toggleTheme: widget.toggleTheme),
      ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: pages[mCurrentIndex]),
        BottomNavigationBar(
          currentIndex: mCurrentIndex,
          onTap: (value) {
            setState(() {
              mCurrentIndex = value;
            });
          },
          items: const [
            //1
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_outline),
              label: "Library",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_basket),
              label: "Basket",
            ),
          ],
        ),
      ],
    );
  }
}

