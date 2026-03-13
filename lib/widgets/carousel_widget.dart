import 'package:flutter/material.dart';
import 'pinch_zoom.dart';

class CarouselWidget extends StatefulWidget {

  final List<String> images;

  const CarouselWidget({super.key, required this.images});

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {

  int page = 0;

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        SizedBox(
          height: 350,
          child: PageView.builder(
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => page = i),
            itemBuilder: (_, i) {
              return PinchZoom(image: widget.images[i]);
            },
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.images.length, (i) {

            return Container(
              margin: const EdgeInsets.all(3),
              width: page == i ? 8 : 6,
              height: page == i ? 8 : 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: page == i ? Colors.blue : Colors.grey,
              ),
            );

          }),
        )

      ],
    );

  }
}