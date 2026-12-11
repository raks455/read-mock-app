import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomLogoCard extends StatelessWidget {
  const CustomLogoCard({super.key, required this.imageUrl, this.height = 80});

  final String imageUrl;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          BoxDecoration(color: Colors.grey.shade300, shape: BoxShape.circle),
      child: Padding(
        padding: const EdgeInsets.all(1.0),
        child: Container(
          decoration:
              const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Center(
                child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                height: height,
                width: height,
                fit: BoxFit.fitHeight,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 1.0,
                  ),
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            )),
          ),
        ),
      ),
    );
  }
}
