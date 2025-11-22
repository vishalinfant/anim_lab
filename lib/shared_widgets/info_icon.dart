import 'package:flutter/material.dart';

class InfoIcon extends StatelessWidget {
  final VoidCallback onPressed;
  const InfoIcon({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: onPressed,
        icon: Icon(Icons.info)
    );
  }
}
