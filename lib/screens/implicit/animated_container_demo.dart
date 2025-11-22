import 'package:anim_lab/shared_widgets/my_app_bar.dart';
import 'package:flutter/material.dart';

import '../../shared_widgets/info_bottom_sheet.dart';
import '../../shared_widgets/info_fab.dart';

class AnimatedContainerDemo extends StatefulWidget {
  final String title;
  const AnimatedContainerDemo({super.key, required this.title});

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {

  bool toggled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: MyAppBar(title: widget.title),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() => toggled = !toggled);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            width: toggled ? 200 : 120,
            height: toggled ? 120 : 200,
            decoration: BoxDecoration(
              color: toggled ? Colors.blue : Colors.orange,
              borderRadius: BorderRadius.circular(toggled ? 20 : 60),
            ),
            child: Center(
              child: Text("Click Here"),
            ),
          ),
        ),
      ),
      floatingActionButton: InfoFab(
        title: "Animated Container",
        description: "Smooth size, color & radius change",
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
