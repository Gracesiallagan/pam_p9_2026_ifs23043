class Drink {
  final int id;
  final String text;
  final String createdAt;

  Drink({
    required this.id,
    required this.text,
    required this.createdAt,
  });

  factory Drink.fromJson(Map<String, dynamic> json) {
    return Drink(
      id: json['id'],
      text: json['text'],
      createdAt: json['created_at'],
    );
  }
}
