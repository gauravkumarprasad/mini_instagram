import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class PinchZoom extends StatelessWidget {

  final String image;

  const PinchZoom({super.key, required this.image});

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,
          PageRouteBuilder(
            opaque: false,
            pageBuilder: (_, __, ___) {

              return Scaffold(
                backgroundColor: Colors.black,
                body: Center(
                  child: InteractiveViewer(
                    child: CachedNetworkImage(
                      imageUrl: image,
                    ),
                  ),
                ),
              );

            },
          ),
        );

      },

      child: CachedNetworkImage(
        imageUrl: image,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 360,
        errorWidget: (_, __, ___) =>
        const Icon(Icons.error),
      ),
    );

  }
}