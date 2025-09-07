// Model for chain post data
class ChainPost {
  final String id;
  final String title;
  final String content;
  final String author;
  final DateTime createdAt;
  final int likes;
  final List<String> tags;
  final String? imageUrl;

  ChainPost({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.createdAt,
    required this.likes,
    required this.tags,
    this.imageUrl,
  });
}
