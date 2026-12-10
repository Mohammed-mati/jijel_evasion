class Escapade {
  final String id;
  final String plage;
  final String date;
  final int personnes;
  final String notes;

  Escapade({
    required this.id,
    required this.plage,
    required this.date,
    required this.personnes,
    required this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'plage': plage,
      'date': date,
      'personnes': personnes,
      'notes': notes,
    };
  }

  factory Escapade.fromJson(Map<String, dynamic> json) {
    return Escapade(
      id: json['id'],
      plage: json['plage'],
      date: json['date'],
      personnes: json['personnes'],
      notes: json['notes'],
    );
  }
}
