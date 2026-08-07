class Post {
  final int? userId;
  final int? id;
  final String? title;
  final bool? completed;

  const Post({this.userId, this.id, this.title, this.completed});

  // Converte JSON para o objeto Post
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] as int?,
      id: json['id'] as int?,
      title: json['title'] as String?,
      completed: json['completed'] as bool?,
    );
  }

  // Converte o objeto Post para JSON (usado no POST)
  Map<String, dynamic> toJson() {
    return {'userId': userId, 'id': id, 'title': title, 'completed': completed};
  }
}
