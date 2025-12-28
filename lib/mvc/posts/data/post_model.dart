class PostModel {
  final int id;
  final String title;
  final String author;
  final String article;

  PostModel({
    required this.id,
    required this.title,
    required this.author,
    required this.article,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      article: json['article'],
    );
  }
}
