import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../services/book_service.dart';
import '../../services/user_service.dart';
import '../../widgets/home_cell.dart';

class BasketScreen extends StatefulWidget {
  final VoidCallback? toggleTheme;
  
  const BasketScreen({super.key, this.toggleTheme});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  final BookService _bookService = BookService();
  String? _currentUserEmail;
  Future<List<Book>>? _booksFuture;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Rafraîchir la liste quand l'écran revient au focus
    _refreshBooks();
  }

  Future<void> _loadCurrentUser() async {
    final userService = UserService();
    final user = await userService.getCurrentUser();
    if (mounted) {
      setState(() {
        _currentUserEmail = user.email.isNotEmpty ? user.email : null;
      });
      _refreshBooks();
    }
  }

  void _refreshBooks() {
    setState(() {
      _booksFuture = _bookService.fetchBasketBooks(userEmail: _currentUserEmail);
    });
  }

  Future<List<Book>> _fetchBooks() async {
    return await _bookService.fetchBasketBooks(userEmail: _currentUserEmail);
  }

  Future<void> _deleteBook(Book book) async {
    await _bookService.deleteBookByName(
      book.name,
      userEmail: _currentUserEmail,
    );
    if (mounted) {
      setState(() {}); // Rafraîchir la liste
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF216BEB),
        title: const Text(
          "Basket",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          if (widget.toggleTheme != null)
            IconButton(
              icon: const Icon(Icons.brightness_6),
              onPressed: widget.toggleTheme,
              tooltip: 'Changer le thème',
            ),
        ],
      ),
      body: FutureBuilder<List<Book>>(
        future: _booksFuture ?? _fetchBooks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Erreur : ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final books = snapshot.data ?? [];

          if (books.isEmpty) {
            return const Center(
              child: Text(
                "Votre panier est vide",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Dismissible(
                key: Key('${book.name}_$index'),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.red,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) {
                  _deleteBook(book);
                  _refreshBooks(); // Rafraîchir après suppression
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${book.name} supprimé du panier'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                child: HomeCell(book),
              );
            },
          );
        },
      ),
    );
  }
}

