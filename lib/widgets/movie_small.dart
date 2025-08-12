import 'package:flutter/material.dart';

class MovieSmall extends StatelessWidget {
  final String thumb;
  final String title;

  const MovieSmall({super.key, required this.thumb, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                blurRadius: 15,
                offset: Offset(10, 10),
                color: Colors.black.withAlpha(122),
              ),
            ],
          ),
          clipBehavior: Clip.hardEdge,
          child: Row(
            children: [
              Image.network(thumb, fit: BoxFit.cover),
              SizedBox(width: 10),
              Text(title),
            ],
          ),
        ),
      ],
    );
  }
}
