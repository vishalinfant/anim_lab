import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MyAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      leading: IconButton(
          onPressed: (){
            context.pop();
          },
          icon: Icon(Icons.arrow_back, color: Colors.white,)
      ),
      backgroundColor: Colors.deepPurpleAccent,
      title: Text(title,
        style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
        ),),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
