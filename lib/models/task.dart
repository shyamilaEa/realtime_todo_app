class Task {
  String id;
  String title;
  String description;
  String ownerId;
  List<String> sharedWith;
  DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.ownerId,
    required this.sharedWith,
    required this.createdAt,
  });

  factory Task.fromMap(Map<String, dynamic> map, String id) {
    return Task(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      ownerId: map['ownerId'] ?? '',
      sharedWith: List<String>.from(map['sharedWith'] ?? []),
      createdAt: (map['createdAt'] as dynamic).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'ownerId': ownerId,
      'sharedWith': sharedWith,
      'createdAt': createdAt,
    };
  }
}
