class Person {
  String? name;
  int? estimatedAge;
  String? nationality;
  DateTime dateTime;
  String? location;
  String description;
  String? photoPath;
  String? audioPath;

  Person({
    this.name,
    this.estimatedAge,
    this.nationality,
    required this.dateTime,
    this.location,
    required this.description,
    this.photoPath,
    this.audioPath,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'estimatedAge': estimatedAge,
        'nationality': nationality,
        'dateTime': dateTime.toIso8601String(),
        'location': location,
        'description': description,
        'photoPath': photoPath,
        'audioPath': audioPath,
      };

  factory Person.fromJson(Map<String, dynamic> json) => Person(
        name: json['name'],
        estimatedAge: json['estimatedAge'],
        nationality: json['nationality'],
        dateTime: DateTime.parse(json['dateTime']),
        location: json['location'],
        description: json['description'],
        photoPath: json['photoPath'],
        audioPath: json['audioPath'],
      );
}
