import 'package:flutter/material.dart';
import '../Screens/HomeScreen/home_screen.dart';
import '../Screens/LibraryScreen/library_screen.dart';
import '../Screens/BasketScreen/basket_screen.dart';

class MyTabBar extends StatefulWidget {
  final VoidCallback? toggleTheme;

  const MyTabBar({super.key, this.toggleTheme});

  @override
  State<MyTabBar> createState() => _MyTabBarState();
}

class _MyTabBarState extends State<MyTabBar> with TickerProviderStateMixin {
  List<Widget> get pages => [
        HomeScreen(toggleTheme: widget.toggleTheme),
        LibraryScreen(toggleTheme: widget.toggleTheme),
        BasketScreen(toggleTheme: widget.toggleTheme),
      ];

  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      setState(() {}); // Mettre à jour l'état quand l'onglet change
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 33, 107, 235),
        title: const Text(
          "Store INSAT",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (widget.toggleTheme != null)
            IconButton(
              icon: const Icon(Icons.brightness_6),
              onPressed: widget.toggleTheme,
              tooltip: 'Changer le thème',
            ),
        ],
        bottom: TabBar(
          controller: tabController,
          labelColor: Colors.white,
          tabs: const [
            Tab(
              icon: Icon(Icons.home_outlined),
              text: "Home",
            ),
            Tab(
              icon: Icon(Icons.bookmark_outline),
              text: "Library",
            ),
            Tab(
              icon: Icon(Icons.shopping_bag),
              text: "Basket",
            ),
          ],
        ),
      ),
      body: pages[tabController.index],
    );
  }
}

