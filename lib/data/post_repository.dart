import 'dart:async';
import 'post_model.dart';

class PostRepository {

  Future<List<PostModel>> fetchPosts(int page) async {

    await Future.delayed(const Duration(milliseconds: 1500));

    return List.generate(10, (i) {

      return PostModel(
        user: "user_${page}_$i",
        profile: "https://i.pravatar.cc/150?img=${i+page}",
        images: [
          "https://picsum.photos/id/${i+30}/500/600",
          "https://picsum.photos/id/${i+60}/500/600",
          "https://picsum.photos/id/${i+90}/500/600",
        ],
      );

    });

  }

}