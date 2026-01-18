class Note {
  final int? id;
  final String title;
  final String description;
  final String lastModified;

  Note({
    required this.title,
    required this.description,
    required this.lastModified,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'last_modified': lastModified,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      lastModified: map['last_modified'] as String,
    );
  }

  @override
  String toString() {
    return 'ElectronicNote{id: $id, title: $title, description: $description}';
  }
}
