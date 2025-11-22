import 'package:anim_lab/utils/helpers/my_animation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../utils/routes/route_names.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  
  List<MyAnimation> list = [
    MyAnimation(name: "Animated Container", routeName: RouteNames.animatedContainerDemo),
    MyAnimation(name: "Animated Opacity", routeName: RouteNames.animatedOpacityDemo),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.deepPurpleAccent,
        title: Text("Dashboard",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold
        ),),
      ),
      body: ListView.separated(
        separatorBuilder: (context, _){
          return const Divider();
        },
        itemCount: list.length,
          itemBuilder: (context, index){
            final animation = list[index];
            return ListTile(
              onTap: (){
                context.push(
                    animation.routeName,
                  extra: {
                      "title": animation.name
                  }
                );
              },
              title: Text(animation.name,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500
              ),),
            );
          }
      ),
    );
  }
}
