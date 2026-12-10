class UserAccount {
  final String nomComplet;
  final String email;
  final String passwordHash;
  final String salt;

  const UserAccount({
    required this.nomComplet,
    required this.email,
    required this.passwordHash,
    required this.salt,
  });

  Map<String, dynamic> toJson() {
    return {
      'nomComplet': nomComplet,
      'email': email,
      'passwordHash': passwordHash,
      'salt': salt,
    };
  }

  factory UserAccount.fromJson(Map<String, dynamic> json) {
    return UserAccount(
      nomComplet: json['nomComplet'],
      email: json['email'],
      passwordHash: json['passwordHash'],
      salt: json['salt'],
    );
  }
}
