import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/feed_provider.dart';
import 'carousel_widget.dart';

class PostWidget extends StatelessWidget {

  final int index;

  const PostWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {

    final p = context.watch<FeedProvider>();
    final post = p.posts[index];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post.profile),
          ),
          title: Text(post.user),
          trailing: const Icon(Icons.more_vert),
        ),

        CarouselWidget(images: post.images),

        Row(
          children: [

            IconButton(
              icon: Icon(
                post.liked
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: post.liked ? Colors.red : Colors.black,
              ),
              onPressed: () => p.toggleLike(index),
            ),

            IconButton(
              icon: const Icon(Icons.comment_outlined),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Not Implemented"),
                  ),
                );
              },
            ),

            const Spacer(),

            IconButton(
              icon: Icon(
                post.saved
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),
              onPressed: () => p.toggleSave(index),
            )

          ],
        ),

        const SizedBox(height: 20)

      ],
    );

  }
}