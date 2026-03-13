import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/feed_provider.dart';
import '../widgets/post_widget.dart';
import '../widgets/story_widget.dart';
import '../widgets/shimmer_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final scroll = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {

      final p =
      Provider.of<FeedProvider>(context, listen: false);

      p.loadInitial();

    });

    scroll.addListener(() {
      if (scroll.position.pixels >
          scroll.position.maxScrollExtent - 500) {

        Provider.of<FeedProvider>(context, listen: false)
            .loadMore();

      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final p = context.watch<FeedProvider>();

    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: .3,
        centerTitle: false,

        title: const Text(
          "Instagram",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 28,
            letterSpacing: 1,
          ),
        ),

        actions: const [
          Icon(Icons.add_box_outlined,
              color: Colors.black, size: 26),
          SizedBox(width: 18),
          Icon(Icons.favorite_border,
              color: Colors.black, size: 26),
          SizedBox(width: 18),
          Icon(Icons.send,
              color: Colors.black, size: 26),
          SizedBox(width: 12),
        ],
      ),

      body: p.loading && p.posts.isEmpty
          ? const ShimmerWidget()
          : RefreshIndicator(
        onRefresh: () async {
          await p.loadInitial();
        },
        child: ListView.builder(
          controller: scroll,
          physics: const BouncingScrollPhysics(),

          itemCount: p.posts.length + 2,

          itemBuilder: (_, i) {

            if (i == 0) {
              return Column(
                children: const [
                  SizedBox(height: 8),
                  StoryWidget(),
                  Divider(
                    thickness: .4,
                    color: Colors.grey,
                  )
                ],
              );
            }

            if (i == p.posts.length + 1) {
              return p.loading
                  ? const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 1.5,
                  ),
                ),
              )
                  : const SizedBox();
            }

            return PostWidget(index: i - 1);
          },
        ),
      ),
    );
  }
}