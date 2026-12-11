class Rating {
  final String destination;
  final int stars;
  final String comment;
  final String date;

  const Rating({
    required this.destination,
    required this.stars,
    required this.comment,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'destination': destination,
      'stars': stars,
      'comment': comment,
      'date': date,
    };
  }

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      destination: json['destination'] as String,
      stars: json['stars'] as int,
      comment: json['comment'] as String,
      date: json['date'] as String,
    );
  }
}
