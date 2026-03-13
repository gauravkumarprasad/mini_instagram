import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {

  const StoryWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 15,
        itemBuilder: (_, i) {

          return Container(
            width: 80,
            margin: const EdgeInsets.all(8),
            child: Column(
              children: [

                CircleAvatar(
                  radius: 30,
                  backgroundImage:
                  NetworkImage("https://i.pravatar.cc/150?img=$i"),
                ),

                const SizedBox(height: 5),

                Text("user$i",
                    overflow: TextOverflow.ellipsis)

              ],
            ),
          );

        },
      ),
    );

  }
}