class KPopPost {
  final String username;
  final String imageUrl;
  final String message;
  final bool isVideo;

  KPopPost({
    required this.username,
    required this.imageUrl,
    required this.message,
    this.isVideo = false
  });
}