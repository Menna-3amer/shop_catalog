import 'package:flutter/material.dart';
import 'package:shop_catalog/widgets/page_dots.dart';
import 'package:shop_catalog/widgets/product_image.dart';

class ImageGallery extends StatefulWidget {
  const ImageGallery({super.key, required this.images, required this.heroTag});

  final List<String> images;
  final String heroTag;

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 300,
          width: double.infinity,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (index) => setState(() => _page = index),
            itemBuilder: (context, index) {
              final image = ProductImage(url: widget.images[index]);
              return index == 0 ? Hero(tag: widget.heroTag, child: image) : image;
            },
          ),
        ),
        if (widget.images.length > 1)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: PageDots(count: widget.images.length, current: _page),
          ),
      ],
    );
  }
}
