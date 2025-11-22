import 'package:flutter/material.dart';

class InfoFab extends StatelessWidget {
  final String title;
  final String? label;
  final String description;
  final Function(String title, String description) onPressed;

  const InfoFab({
    super.key,
    required this.title,
    this.label,
    required this.description,
    required this.onPressed
  });


  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      label: Text(label ?? "Info",
      style: TextStyle(color: Colors.white, fontSize: 16),),
      backgroundColor: Colors.blueAccent,
      onPressed: (){
        onPressed(title, description);
      },
      icon: const Icon(Icons.info_outline, color: Colors.white));
  }

}