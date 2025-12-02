import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../services/book_service.dart';
import '../../services/user_service.dart';

class DetailsScreen extends StatefulWidget {
  static const String routeName = "/Details";
  
  final Book? book;

  const DetailsScreen({super.key, this.book});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int quantity = 10; // quantité initiale
  Book? _book;

  Book get book {
    if (_book != null) return _book!;
    // Récupérer le book depuis les arguments si disponible
    if (widget.book != null) {
      _book = widget.book!;
    } else {
      // Récupérer depuis les arguments de la route nommée
      _book = ModalRoute.of(context)?.settings.arguments as Book;
    }
    return _book!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF216BEB),
        title: Text(
          book.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1 Image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              book.image,
              width: 250,
              //height: 300,
              //fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),

          // 2 Description
          const Text(
            "Lorem ipsum dolor sit amet consectetur adipiscing elit. "
            "Sed non risus. Suspendisse lectus tortor, dignissim sit amet, "
            "adipiscing nec, ultricies sed, dolor. Cras elementum ultrices diam. "
            "Maecenas ligula massa, varius a, semper congue.",
            textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          //const SizedBox(height: 16),

          // 3 Price
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "${book.price} TND",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 4 Quantity display
          Center(
            child: Text(
              "Quantity: $quantity",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 16),

          // 5 Purchase button
          Center(
            child: ElevatedButton.icon(
              onPressed: () async {
                if (quantity > 0) {
                  // Récupérer l'utilisateur actuel
                  final userService = UserService();
                  final currentUser = await userService.getCurrentUser();
                  
                  // Ajouter le livre à la base de données
                  final bookService = BookService();
                  await bookService.addBookToBasket(
                    book,
                    userEmail: currentUser.email.isNotEmpty ? currentUser.email : null,
                  );
                  
                  // Afficher un message de confirmation
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${book.name} ajouté au panier!'),
                        backgroundColor: Colors.green,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                  
                  setState(() {
                    quantity--; // décrémenter à chaque achat
                  });
                }
              },
              icon: const Icon(Icons.shopping_bag),
              label: const Text(
                "Purchase",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
