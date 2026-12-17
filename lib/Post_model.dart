class Post {
  final int? id;
  final String title;
  final String content;
  final String? authorId;
  final DateTime? createdAt;

  Post({
    this.id,
    required this.title,
    required this.content,
    this.authorId,
    this.createdAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
      authorId: json['author_id'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }
}
