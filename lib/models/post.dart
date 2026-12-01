class Post {
  // The server generates an ID when a new post is created.
  final int? id;
  final int userId;
  final String title;
  final String body;

  const Post({
    this.id,
    required this.userId,
    required this.title,
    required this.body,
  });


  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] as int,
      id: json['id'] as int?,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }


  Map<String, dynamic> toJson() {
    return {'userId': userId, 'title': title, 'body': body};
  }
}
