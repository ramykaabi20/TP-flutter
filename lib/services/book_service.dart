import '../models/book.dart';
import 'database_helper.dart';

class BookService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // CREATE - Ajouter un livre au panier
  Future<void> addBookToBasket(Book book, {String? userEmail}) async {
    final database = await _dbHelper.database;
    await database.transaction((txn) async {
      await txn.rawInsert(
        "INSERT INTO book(name, price, image, userEmail) VALUES(?, ?, ?, ?)",
        [book.name, book.price, book.image, userEmail ?? ''],
      );
    });
    print("Book added to basket: ${book.name}");
  }

  // READ - Récupérer tous les livres du panier
  Future<List<Book>> fetchBasketBooks({String? userEmail}) async {
    List<Book> books = [];
    final database = await _dbHelper.database;
    
    await database.transaction((txn) async {
      List<Map> list;
      if (userEmail != null && userEmail.isNotEmpty) {
        // Récupérer les livres d'un utilisateur spécifique
        list = await txn.rawQuery(
          "SELECT * FROM book WHERE userEmail = ?",
          [userEmail],
        );
      } else {
        // Récupérer tous les livres
        list = await txn.rawQuery("SELECT * FROM book");
      }
      
      for (var element in list) {
        books.add(Book(
          element["name"] as String,
          element["price"] as int,
          element["image"].toString(),
        ));
      }
    });
    
    return books;
  }

  // READ - Récupérer un livre par ID
  Future<Book?> getBookById(int id) async {
    final database = await _dbHelper.database;
    final maps = await database.query(
      'book',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      final map = maps.first;
      return Book(
        map['name'] as String,
        map['price'] as int,
        map['image'] as String,
      );
    }
    return null;
  }

  // UPDATE - Mettre à jour un livre
  Future<int> updateBook(int id, Book book) async {
    final database = await _dbHelper.database;
    return await database.update(
      'book',
      {
        'name': book.name,
        'price': book.price,
        'image': book.image,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE - Supprimer un livre du panier
  Future<int> deleteBook(int id) async {
    final database = await _dbHelper.database;
    return await database.delete(
      'book',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE - Supprimer tous les livres du panier
  Future<int> deleteAllBooks({String? userEmail}) async {
    final database = await _dbHelper.database;
    if (userEmail != null && userEmail.isNotEmpty) {
      return await database.delete(
        'book',
        where: 'userEmail = ?',
        whereArgs: [userEmail],
      );
    } else {
      return await database.delete('book');
    }
  }

  // DELETE - Supprimer un livre par nom (pour éviter les doublons)
  Future<int> deleteBookByName(String name, {String? userEmail}) async {
    final database = await _dbHelper.database;
    if (userEmail != null && userEmail.isNotEmpty) {
      return await database.delete(
        'book',
        where: 'name = ? AND userEmail = ?',
        whereArgs: [name, userEmail],
      );
    } else {
      return await database.delete(
        'book',
        where: 'name = ?',
        whereArgs: [name],
      );
    }
  }
}

