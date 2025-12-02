import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../services/user_service.dart';

class TestSharedPrefScreen extends StatefulWidget {
  const TestSharedPrefScreen({super.key});

  @override
  State<TestSharedPrefScreen> createState() => _TestSharedPrefScreenState();
}

class _TestSharedPrefScreenState extends State<TestSharedPrefScreen> {
  final UserService _userService = UserService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  String _statusMessage = '';
  User? _currentUser;

  @override
  void dispose() {
    _emailController.dispose();
    _fullNameController.dispose();
    super.dispose();
  }

  // Test: Sauvegarder un utilisateur
  Future<void> _testSaveUser() async {
    if (_emailController.text.isEmpty || _fullNameController.text.isEmpty) {
      setState(() {
        _statusMessage = 'Veuillez remplir tous les champs';
      });
      return;
    }

    User user = User(
      email: _emailController.text,
      fullName: _fullNameController.text,
    );

    await _userService.saveCurrentUser(user);
    setState(() {
      _statusMessage = 'Utilisateur sauvegardé avec succès!\nVérifiez la console pour les logs.';
    });
  }

  // Test: Récupérer l'utilisateur
  Future<void> _testGetUser() async {
    User user = await _userService.getCurrentUser();
    setState(() {
      _currentUser = user;
      if (user.email.isNotEmpty && user.fullName.isNotEmpty) {
        _statusMessage = 'Utilisateur récupéré:\nEmail: ${user.email}\nNom: ${user.fullName}\nVérifiez la console pour les logs.';
      } else {
        _statusMessage = 'Aucun utilisateur trouvé dans SharedPreferences';
      }
    });
  }

  // Test: Supprimer l'utilisateur
  Future<void> _testClearUser() async {
    await _userService.clearCurrentUser();
    setState(() {
      _currentUser = null;
      _statusMessage = 'Données utilisateur supprimées avec succès!\nVérifiez la console pour les logs.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF216BEB),
        title: const Text(
          "Test SharedPreferences",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Champs de saisie
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Entrez l\'email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _fullNameController,
              decoration: const InputDecoration(
                labelText: 'Nom complet',
                hintText: 'Entrez le nom complet',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 24),

            // Boutons de test
            ElevatedButton.icon(
              onPressed: _testSaveUser,
              icon: const Icon(Icons.save),
              label: const Text('Sauvegarder utilisateur'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _testGetUser,
              icon: const Icon(Icons.download),
              label: const Text('Récupérer utilisateur'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _testClearUser,
              icon: const Icon(Icons.delete),
              label: const Text('Supprimer utilisateur'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            const SizedBox(height: 24),

            // Affichage du statut
            if (_statusMessage.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[400]!),
                ),
                child: Text(
                  _statusMessage,
                  style: const TextStyle(fontSize: 14),
                ),
              ),

            // Affichage de l'utilisateur actuel
            if (_currentUser != null &&
                _currentUser!.email.isNotEmpty &&
                _currentUser!.fullName.isNotEmpty)
              Card(
                color: Colors.blue[50],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Utilisateur actuel:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Email: ${_currentUser!.email}'),
                      Text('Nom: ${_currentUser!.fullName}'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

