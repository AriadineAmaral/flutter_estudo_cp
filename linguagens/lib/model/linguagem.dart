class Linguagem {
  final int id;
  final String name;
  final String logo;
  final String description;
  Linguagem({
    required this.id,
    required this.name,
    required this.logo,
    required this.description,
  });
  factory Linguagem.fromJson(Map<String, dynamic> json) => Linguagem(
    id: json['id'] as int,
    name: json['name'] as String,
    logo: json['logo'] as String,
    description: json['description'] as String,
  );
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'logo': logo,
    'description': description,
  };
}
