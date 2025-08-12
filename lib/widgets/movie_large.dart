import 'package:flutter/material.dart';

class MovieLarge extends StatelessWidget {
  final String thumb;
  final double width, height;

  const MovieLarge({
    super.key,
    required this.thumb,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        // border: BoxBorder.all(color: Colors.red),
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            offset: Offset(10, 10),
            color: Colors.black.withAlpha(122),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Image.network(thumb, fit: BoxFit.cover),
    );
  }
}
