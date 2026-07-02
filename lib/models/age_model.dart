class AgeModel {
  final String name;
  final int age;

  AgeModel({required this.name, required this.age});

  factory AgeModel.fromJson(Map<String, dynamic> json) {
    return AgeModel(
      name: json['name'] ?? '',
      age: json['age'] ?? 0,
    );
  }

  String get category {
    if (age < 13) return 'Niño';
    if (age < 18) return 'Adolescente';
    if (age < 60) return 'Adulto';
    return 'Anciano';
  }

  String get imageUrl {

    if (age < 13) return 'assets/images/nino.png';
    if (age < 18) return 'assets/images/desarrollador.png';
    if (age < 60) return 'assets/images/Adulto.png';
    return 'assets/images/Anciano.png';
  }
}