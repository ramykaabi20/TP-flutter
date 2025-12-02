import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../widgets/home_cell.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/Home";
  
  final VoidCallback? toggleTheme;
  
  const HomeScreen({super.key, this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    final books = [
      Book("L'ombre du vent", 40, 'assets/images/image1.png'),
      Book("La Prof  McFADDEN", 50, 'assets/images/image1.png'),
      Book("Le prisonnier du ciel", 40, 'assets/images/image1.png'),
      Book("La femme de ménage", 50, 'assets/images/image1.png'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF216BEB),
        title: const Text(
          "Store INSAT",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          if (toggleTheme != null)
            IconButton(
              icon: const Icon(Icons.brightness_6),
              onPressed: toggleTheme,
              tooltip: 'Changer le thème',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, index) {
            return HomeCell(books[index]);
          },
        ),
      ),
    );
  }
}
