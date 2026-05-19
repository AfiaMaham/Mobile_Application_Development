import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gofit_fitness_application/helpers/constants.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> images;

  const ImageCarousel({
    super.key,
    required this.images,
  });

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  late PageController _controller;
  int _activeIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = PageController(initialPage: 0);

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted) return;

      if (_activeIndex < widget.images.length - 1) {
        _activeIndex++;
      } else {
        _activeIndex = 0;
      }

      _controller.animateToPage(
        _activeIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 250,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  _activeIndex = index;
                });
              },
              itemCount: widget.images.length,
              itemBuilder: (context, i) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(widget.images[i], fit: BoxFit.cover,)

                  ],
                );
              },
            ),
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.images.length, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: _activeIndex == index ? 18 : 6,
              decoration: BoxDecoration(
                color: _activeIndex == index
                    ? AppColors.deepPurple
                    : Colors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }
}