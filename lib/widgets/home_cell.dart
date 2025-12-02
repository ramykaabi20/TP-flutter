import 'package:flutter/material.dart';
import '../models/book.dart';
import '../Screens/DetailsScreen/details_screen.dart';

class HomeCell extends StatelessWidget {
  final Book book;

  const HomeCell(this.book, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 2,
      child: InkWell(
        onTap: () {
          print(book.name);
          //Named route
          Navigator.pushNamed(
            context,
            DetailsScreen.routeName,
            arguments: book,
          );
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
            // Image du livre (à gauche)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                book.image,
                width: 80,
                height: 110,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),

            // Nom + Prix (à droite)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end, // aligner à droite
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    book.name,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${book.price}TND",
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}
