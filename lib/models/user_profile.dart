class UserProfile {
  final String nom;
  final String prenom;
  final String email;
  final String telephone;

  const UserProfile({
    required this.nom,
    required this.prenom,
    required this.email,
    required this.telephone,
  });

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'telephone': telephone,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      email: json['email'] ?? '',
      telephone: json['telephone'] ?? '',
    );
  }
}
