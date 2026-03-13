class PostModel {
  final String user;
  final String profile;
  final List<String> images;

  bool liked;
  bool saved;

  PostModel({
    required this.user,
    required this.profile,
    required this.images,
    this.liked = false,
    this.saved = false,
  });
}