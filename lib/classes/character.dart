class Character {
  final String name;
  final String height;
  final String birth_year;
  final String gender;
  final String skin_color;

  Character({
    required this.name,
    required this.height,
    required this.birth_year,
    required this.gender,
    required this.skin_color,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'],
      height: json['height'],
      birth_year: json['birth_year'],
      gender: json['gender'],
      skin_color: json['skin_color'],
    );
  }
}
