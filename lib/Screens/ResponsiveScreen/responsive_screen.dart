import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../widgets/home_cell.dart';
import '../DetailsScreen/details_screen.dart';

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final books = [
      Book("L'ombre du vent", 40, 'assets/images/image1.png'),
      Book("La Prof McFADDEN", 50, 'assets/images/image1.png'),
      Book("Le prisonnier du ciel", 40, 'assets/images/image1.png'),
      Book("La femme de ménage", 50, 'assets/images/image1.png'),
    ];

    // Détecter la largeur de l'écran
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 600; // Breakpoint à 600px

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF216BEB),
        title: const Text(
          "Responsive Layout",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: isWideScreen
          ? _buildWideLayout(context, books) // Layout pour écrans larges (tablette/desktop)
          : _buildNarrowLayout(context, books), // Layout pour écrans étroits (mobile)
    );
  }

  // Layout pour écrans étroits (mobile) - une seule colonne
  Widget _buildNarrowLayout(BuildContext context, List<Book> books) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: books.length,
      itemBuilder: (context, index) {
        return HomeCell(books[index]);
      },
    );
  }

  // Layout pour écrans larges (tablette/desktop) - deux colonnes (master-detail)
  Widget _buildWideLayout(BuildContext context, List<Book> books) {
    return Row(
      children: [
        // Panneau gauche : Liste des livres
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.grey[100],
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: books.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                  child: ListTile(
                    leading: Image.asset(
                      books[index].image,
                      width: 60,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                    title: Text(books[index].name),
                    subtitle: Text("${books[index].price} TND"),
                    onTap: () {
                      // Navigation vers le panneau de détail
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(book: books[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
        // Divider vertical
        const VerticalDivider(width: 1),
        // Panneau droit : Détails du livre sélectionné (ou message par défaut)
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.book_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Sélectionnez un livre",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Cliquez sur un livre dans la liste pour voir ses détails",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

