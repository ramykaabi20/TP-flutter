class User {
  String email;
  String fullName;

  User({
    this.email = '',
    this.fullName = '',
  });

  // Méthode pour créer un User depuis un Map (utile pour la sérialisation)
  User.fromMap(Map<String, dynamic> map)
      : email = map['email'] ?? '',
        fullName = map['fullName'] ?? '';

  // Méthode pour convertir un User en Map
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'fullName': fullName,
    };
  }

  @override
  String toString() {
    return 'User{email: $email, fullName: $fullName}';
  }
}

