import 'dart:typed_data';

class Student {
  String name;
  String id;
  String major;
  String email;
  String imageUrl;
  Uint8List? imageBytes;

  Student({
    required this.name,
    required this.id,
    required this.major,
    required this.email,
    required this.imageUrl,
    this.imageBytes,
  });

  Student copyWith({String? name, String? id, String? major, String? email, String? imageUrl, Uint8List? imageBytes}) {
    return Student(
      name: name ?? this.name,
      id: id ?? this.id,
      major: major ?? this.major,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
      imageBytes: imageBytes ?? this.imageBytes,
    );
  }
}
