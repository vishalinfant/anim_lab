import 'package:flutter/material.dart';

import '../../shared_widgets/info_bottom_sheet.dart';
import '../../shared_widgets/info_fab.dart';
import '../../shared_widgets/my_app_bar.dart';

class AnimatedOpacityDemo extends StatefulWidget {
  final String title;
  const AnimatedOpacityDemo({super.key, required this.title});

  @override
  AnimatedOpacityDemoState createState() => AnimatedOpacityDemoState();
}

class AnimatedOpacityDemoState extends State<AnimatedOpacityDemo> {
  bool visible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(title: widget.title),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: visible ? 1 : 0,
              child: const Text(
                "Hello Flutter!",
                style: TextStyle(fontSize: 24),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => visible = !visible),
              child: const Text("Toggle"),
            )
          ],
        ),
      ),
      floatingActionButton: InfoFab(
        title: "Animated Opacity - Fade in/out",
        description: "Tap to hide/show text smoothly",
        onPressed: (String title, String description){
          _showInfo(title: title, description: description);
        },
      ),
    );
  }

  void _showInfo({required String title, required String description}) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return InfoBottomSheet(
          title: title,
          message: description,
        );
      },
    );
  }

}