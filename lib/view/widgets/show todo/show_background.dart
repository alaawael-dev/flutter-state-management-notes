import 'package:flutter/material.dart';

class ShowBackground extends StatelessWidget {
  final int direction;

  const ShowBackground({
    super.key,
    required this.direction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      color: Colors.red,
      alignment:
          direction == 0 ? Alignment.centerLeft : Alignment.centerRight,
      child: const Icon(Icons.delete, color: Colors.white, size: 30),
    );
  }
}