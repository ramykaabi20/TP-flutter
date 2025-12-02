import 'package:flutter/material.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/my_tab_bar.dart';
import '../ResponsiveScreen/responsive_screen.dart';
import '../TestSharedPrefScreen/test_shared_pref_screen.dart';

class MainScreen extends StatefulWidget {
  final VoidCallback toggleTheme;

  const MainScreen({super.key, required this.toggleTheme});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool useBottomNavBar = true; // true pour BottomNavBar, false pour TabBar

  void switchToBottomNavBar() {
    setState(() {
      useBottomNavBar = true;
    });
    Navigator.pop(context); // Fermer le drawer
  }

  void switchToTabBar() {
    setState(() {
      useBottomNavBar = false;
    });
    Navigator.pop(context); // Fermer le drawer
  }

  @override
  Widget build(BuildContext context) {
    if (useBottomNavBar) {
      return Scaffold(
        drawer: Drawer(
          child: Scaffold(
            appBar: AppBar(
              actions: [
                IconButton(
                  icon: const Icon(Icons.brightness_6),
                  onPressed: widget.toggleTheme,
                  tooltip: 'Changer le thème',
                ),
              ],
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset("assets/images.jpeg", width: 100),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.navigation),
                    title: const Text("Bottom Navigation"),
                    onTap: switchToBottomNavBar,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.tab),
                    title: const Text("Tab Bar"),
                    onTap: switchToTabBar,
                  ),
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.view_quilt),
                    title: const Text("Responsive Layout"),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ResponsiveScreen(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.storage),
                    title: const Text("Test SharedPreferences"),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TestSharedPrefScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        body: BottomNavBar(toggleTheme: widget.toggleTheme),
      );
    } else {
      return Scaffold(
        drawer: Drawer(
          child: Scaffold(
            appBar: AppBar(
              actions: [
                IconButton(
                  icon: const Icon(Icons.brightness_6),
                  onPressed: widget.toggleTheme,
                  tooltip: 'Changer le thème',
                ),
              ],
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset("assets/images.jpeg", width: 100),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.navigation),
                    title: const Text("Bottom Navigation"),
                    onTap: switchToBottomNavBar,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.tab),
                    title: const Text("Tab Bar"),
                    onTap: switchToTabBar,
                  ),
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.view_quilt),
                    title: const Text("Responsive Layout"),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ResponsiveScreen(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.storage),
                    title: const Text("Test SharedPreferences"),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TestSharedPrefScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        body: MyTabBar(toggleTheme: widget.toggleTheme),
      );
    }
  }
}

