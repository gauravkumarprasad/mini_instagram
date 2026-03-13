import 'package:flutter/material.dart';
import '../data/post_model.dart';
import '../data/post_repository.dart';

class FeedProvider extends ChangeNotifier {

  final repo = PostRepository();

  List<PostModel> posts = [];

  bool loading = false;
  int page = 1;

  Future loadInitial() async {

    loading = true;
    notifyListeners();

    posts = await repo.fetchPosts(page);

    loading = false;
    notifyListeners();

  }

  Future loadMore() async {

    if (loading) return;

    loading = true;
    notifyListeners();

    page++;

    final more = await repo.fetchPosts(page);

    posts.addAll(more);

    loading = false;
    notifyListeners();

  }

  void toggleLike(int i) {
    posts[i].liked = !posts[i].liked;
    notifyListeners();
  }

  void toggleSave(int i) {
    posts[i].saved = !posts[i].saved;
    notifyListeners();
  }

}